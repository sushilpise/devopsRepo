trigger AccountTrigger on Account (after insert) {
    boolean bypassTrigger = false;
    system.debug('Inside Trigger');
}