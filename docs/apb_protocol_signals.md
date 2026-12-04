# AMBA APB Protocol Signals

## Clock and Reset
- PCLK: APB clock signal.
- PRESETn: Active-low reset signal.

## Transfer Control
- PSEL: Selects the APB slave.
- PENABLE: Indicates the access phase.
- PREADY: Indicates that the slave is ready to complete the transfer.

## Address and Control
- PADDR: Address for the transfer.
- PWRITE: Selects read or write operation.
- PPROT: Protection attribute signals.

## Data Signals
- PWDATA: Write data from master to slave.
- PRDATA: Read data from slave to master.
- PSTRB: Byte strobe signals for write transfers.

## Error Signal
- PSLVERR: Indicates an error during a transfer.

## APB Transfer Phases
1. Setup phase: PSEL is HIGH and PENABLE is LOW.
2. Access phase: PSEL and PENABLE are HIGH.
3. Transfer completion: The transfer completes when PREADY is HIGH during the access phase.
