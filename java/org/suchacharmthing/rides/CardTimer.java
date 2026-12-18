package org.suchacharmthing.rides;

import java.lang.reflect.Field;

/** Reads the transfer-timer and last-operation fields of the obfuscated card model (e1.c). */
public final class CardTimer {
    public final long firstRide;
    public final long secondRide;
    public final long thirdRide;
    public final long rideDate;
    public final long rideResource;
    public final long paymentDate;
    public final long paymentResource;
    public final long resource;
    public final int count;
    public final int busCounter;
    public final int metroCounter;
    public final int type;
    public final String number;
    public final String name;

    private CardTimer(long firstRide, long secondRide, long thirdRide, long rideDate,
                      long rideResource, long paymentDate, long paymentResource, long resource,
                      int count, int busCounter, int metroCounter, int type,
                      String number, String name) {
        this.firstRide = firstRide;
        this.secondRide = secondRide;
        this.thirdRide = thirdRide;
        this.rideDate = rideDate;
        this.rideResource = rideResource;
        this.paymentDate = paymentDate;
        this.paymentResource = paymentResource;
        this.resource = resource;
        this.count = count;
        this.busCounter = busCounter;
        this.metroCounter = metroCounter;
        this.type = type;
        this.number = number;
        this.name = name;
    }

    public static CardTimer from(Object card) {
        if (card == null) return null;
        try {
            Class<?> c = card.getClass();
            return new CardTimer(
                    longField(c, card, "m"),
                    longField(c, card, "n"),
                    longField(c, card, "o"),
                    longField(c, card, "h"),
                    longField(c, card, "i"),
                    longField(c, card, "j"),
                    longField(c, card, "k"),
                    longField(c, card, "e"),
                    intField(c, card, "p"),
                    intField(c, card, "g"),
                    intField(c, card, "f"),
                    intField(c, card, "c"),
                    stringField(c, card, "a"),
                    stringField(c, card, "d"));
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static long longField(Class<?> c, Object o, String name) throws Exception {
        Field f = c.getField(name);
        Object v = f.get(o);
        return v instanceof Number ? ((Number) v).longValue() : 0L;
    }

    private static int intField(Class<?> c, Object o, String name) throws Exception {
        Field f = c.getField(name);
        Object v = f.get(o);
        return v instanceof Number ? ((Number) v).intValue() : 0;
    }

    private static String stringField(Class<?> c, Object o, String name) {
        try {
            Field f = c.getField(name);
            Object v = f.get(o);
            return v == null ? "" : v.toString();
        } catch (Throwable ignored) {
            return "";
        }
    }

    public int secondsLeft() {
        if (firstRide <= 0L) return 0;
        long left = firstRide + 3_600_000L - System.currentTimeMillis();
        if (left <= 0L) return 0;
        return (int) (left / 1000L);
    }

    public boolean active() {
        return firstRide > 0L && secondsLeft() > 0;
    }

    /** After the second paid trip the third and following trips are free. */
    public int nextFare() {
        return count >= 2 ? 0 : 14;
    }

    public boolean matchesCurrentRide() {
        if (rideDate <= 0L) return true;
        long expected = count <= 1 ? firstRide : count == 2 ? secondRide : thirdRide;
        return expected <= 0L || rideDate == expected;
    }
}
