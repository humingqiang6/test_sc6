const { expect } = require('chai');
const { add, isEven } = require('./mathUtils');

describe('Math Utility Functions', () => {
    describe('add function', () => {
        it('should add two positive numbers correctly', () => {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should add negative numbers correctly', () => {
            const result = add(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add positive and negative numbers correctly', () => {
            const result = add(5, -3);
            expect(result).to.equal(2);
        });

        it('should handle zero correctly', () => {
            const result = add(0, 0);
            expect(result).to.equal(0);
        });
    });

    describe('isEven function', () => {
        it('should return true for even numbers', () => {
            expect(isEven(2)).to.be.true;
            expect(isEven(4)).to.be.true;
            expect(isEven(0)).to.be.true;
            expect(isEven(-2)).to.be.true;
        });

        it('should return false for odd numbers', () => {
            expect(isEven(1)).to.be.false;
            expect(isEven(3)).to.be.false;
            expect(isEven(-1)).to.be.false;
        });

        it('should handle decimal numbers correctly (always false)', () => {
            expect(isEven(2.5)).to.be.false;
            expect(isEven(3.7)).to.be.false;
        });
    });
});