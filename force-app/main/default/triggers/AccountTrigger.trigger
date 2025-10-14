trigger AccountTrigger on Account (after insert) {
    boolean enhancedBypass = false;
    system.debug('Inside Trigger');
}