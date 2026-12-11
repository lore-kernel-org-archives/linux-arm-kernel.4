Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E683606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JDxf8IQc;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AgMLGoQY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ViGGVb9OHYMS1YFbSfIWp72WS5yk53Mzbs1Exg/O5PQ=; b=JDxf8IQcRHqAG0C3TUwZ20uGeZ
	QLphx+ni+avAMe59YlUbz5SmP/w7xrL0+Ka3AfeljAWqZBA0mUyMQ/D3jl+MziWYt+ERtWL9RKmJI
	Hq/umu2zUGrgZHfuIYVWmnl1ZXviRhIeuOwQ8BJUXRZ0HbW2gEIAhZ9cCql8MEFf6dkAV4bMf2imr
	3CvFpdG6UuDur/4bfvEPI0t+A401GfGrv47di2abK5AD48dXUBWFgBrWwhWj5nxRS4gFaT4Ky3+zo
	Wx4NTzCDcv3ZjXyE33Uo//+/UWTCIiX/YjyhwmUTQIaxZySJ1IKmi+VJuiSCNMnbUxsTEV+FYVoeB
	dKmkIjxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqo6-0000000H8ap-3aNL;
	Fri, 11 Dec 2026 02:56:26 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqo4-0000000H8a8-1uXP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:56:25 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5d5df1f13so470053c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796957783; x=1797562583; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViGGVb9OHYMS1YFbSfIWp72WS5yk53Mzbs1Exg/O5PQ=;
        b=AgMLGoQY/n/DfE2TBLswzTjwJLW6VVJdi5jk2a2Zp8ALyljsv/y72CA9tO47ULcQ5e
         cAurEizsN0q01E+Adbt8YE/FJ5WepXFx97whQDmV5HeRRAvv3PFg4dojU7VuRSx43pAD
         7chIdjMcVieD9V7SywYQob57mgFW9g1E4efo8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957783; x=1797562583;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ViGGVb9OHYMS1YFbSfIWp72WS5yk53Mzbs1Exg/O5PQ=;
        b=aEf5o4t4DjgD5eCG/5RDLLe1yzq+vaQurQkdnTB/4MvS3JFU7uFM40Z9NjNADXcMio
         15XGmj6JriK9i50BkXF2lUAep2ZNbgjr1as6tXYPCLCXA2QCRvtdDGK8IzIuNfR+Y+VT
         ANTIICet951KhyUcLhd0uoP/HC8tX4kIUvPSnyxQ21rDgsZhprlOPYrxZxi++Mc1kIkW
         NWfuN8WuldF03OxQRLvSKVtYqEtXWTxIm0q5p2lhR5qBtC80yrBJVRjaQsVkhBms40tT
         Y1l+Z11G+WcNmK5VH46qMyevzYVzrbaGGbgVjBjOtMkB2rfIv/BhRnjTP4QwUpn+zPEj
         hGPQ==
X-Forwarded-Encrypted: i=1; AL+hErEMt168Z9AVpSSzg58OEo16eCx4SfDA/o7yEjDgrQo4jNOcMA0/f5jdjLWZPJ+Jcmd6DxMgjD+wP7Vxs/9fHQsJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+J3dTt9FbYUHXNUPZu41N4LBYKbMKW+1xEV3YncqMadMpq24p/
	KPDMNO3BOQ6zUd2wE0ffeBPA/HvZS98gYayQK5uSYfTeKmo/9HXOfn9aWRSI/1+xyXzwdJsFir5
	py6xx3w==
X-Gm-Gg: AZFdTZeFm+Y+KEnMmQkACaerjtKHkj/lHvIq8aXEHRVRz4SvLh8xGf2/jfcczlflNQq
	i8JZCTsOPyia8LlqCx7F5IlTiU3gZ1L+8pDRWZUBBzUUFqoO6k8SEgJrusdLfme1zdFGbqpAXQR
	dFlX2u3nbCODGbGIvuCcsi/iOBhEKSuNjcEzlQ9fpbIA61jZErSMHCgrh1YfdabZ9GaN0C6An/m
	XEr3W6Ro9dkHoi4f+ChCyeQcg7bVauDFx6UgENQCd5iv93p+F+V6YccXw2pRJwl0RjyENwEMmAZ
	OSOVLJwaAdZsJt8OslTDRFqdPudd7mE4/6eZwHS7x7DcO9MFkg2TxkfM0Ogs9c+fqULGptaU8dO
	giVjuF2RXln2oigvsjK5vCM+r9w2xm831ML8EGVu0jQgND8CYZsCOL55qnUhF6EnbP82PSNJoet
	riv9ON9unrq8W0wyFtAnZqPjpnObLu3aDB11dlPCVhCBUUWeLNJG3W12HMOHU7ia7mqCxGKWZ9U
	LYr+eZ76nLvw1LJeeJmNptz+JUZJVUevpuGiMoCeU4q0tJv0oHSIyeukasqaMFOiQQDhhRP5j17
	jhyk2yE5NxUMSHGdeajae9xSigjNIRP08+fbPLd6qB7eDNO0HCkVB8OkPpgvZLsmnyKcb7PaZnt
	G2id0IUR9kULbb9vtBvhYOC1xE3FyUklI/gw=
X-Received: by 2002:a05:701b:251c:b0:1b5:87a1:b3f with SMTP id a92af1059eb24-1b614dde941mr980081c88.30.1796957783351;
        Thu, 10 Dec 2026 18:56:23 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f3f:75a3:fcf5:4186])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm907768c88.13.2026.12.10.18.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:56:22 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v4 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Thu, 10 Dec 2026 18:56:09 -0800
Message-ID: <20261211025619.3129204-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_185624_504697_0F6107BD 
X-CRM114-Status: GOOD (  27.45  )
X-Spam-Score: -2.9 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


The goal of this series is to land support for the goog-mba (MailBox
Array) IP block that's present in Pixel 10 phones.

As can be seen in the device-tree bindings for the goog-mba IP block,
the mailbox IP block in Pixel 10 phones is fairly sophisticated.
Notably:
* It has hardware features that support queuing, meaning that more
  than one mailbox message can be pending at a time.
* The "channels" in a given mailbox array aren't homogeneous. Each
  "channel" in the mailbox array can have a different amount of memory
  for messages. Really, the "channels" in a mailbox are considered to
  be full single-channel mailboxes and a grouping of mailboxes is
  considered a "mailbox array" (hence the IP block being named "mba").

In order to cleanly support `goog-mba`, improvements are made to the
mailbox core to allow `#mbox-cells = <0>` without a custom xlate and
to allow mailbox drivers that have more than one sub-node (`fwnode`).
For TX queue mode, as suggested in v1 review, `goog-mba` exposes each
hardware queue slot as a virtual mailbox channel rather than adding
queueing support to the mailbox core.

This is a fairly big rewrite from the downstream MBA driver shipping
on Pixel 10 phones, which jumped through some awkward hoops because of
the way it got queuing to work. It has been tested on a Pixel 10 Pro
XL (Mustang) both upstream with work-in-progress Laguna CPM, pinctrl,
PCIe, and RTC drivers (TX/RX queue modes) and ported into our
downstream 6.18 Android kernel against CPM, GDMC (simple mode 4-word
half-duplex TX/RX and oneway), and AOC (simple mode doorbells and
1-word TX).

Links to previous versions:
v1: https://lore.kernel.org/r/20260714222338.2965707-1-dianders@chromium.org/
v2: https://lore.kernel.org/r/20261023235408.3063350-1-dianders@chromium.org/
v3: https://lore.kernel.org/r/20261207221902.1761867-1-dianders@chromium.org/

Changes in v4:
- Drop redundant "bindings" and stale "goog-mba" from subject (Sashiko).
- Order reg before ranges in required (Sashiko).
- Clarify that global registers are read-only for clients (Tudor).
- Drop client-inaccessible host region from parent reg, keeping only
  the global registers (Tudor).
- Constrain ranges to maxItems: 1 (Tudor).
- Enforce 0x1000-byte alignment on child mailbox node names and reg
  offsets (Tudor).
- Drop redundant default value wording from google,rx-payload-words
  description (Tudor).
- Replace google,mba-queue-mode and google,tx-payload-words with
  mutually exclusive google,tx-queue-payload-words,
  google,rx-queue-payload-words, and google,rx-payload-words (Tudor).
- Use generic mailbox@ parent node name in the example and note that
  the parent is not itself a mailbox provider (Tudor).
- Add comments describing the non-queued example sub-nodes (Tudor).
- Update copyright year to 2025-2026.
- Drop redundant third paragraph from commit message (Tudor).
- Drop #include <linux/mod_devicetable.h> (Uwe).
- Rename Kconfig option from GOOG_MBA_MBOX to GOOGLE_MBA (Tudor).
- Update copyright headers to 2025-2026 without "(c)" (Tudor).
- Remove goog-mba-priv.h and move private structs into goog-mba.c with
  top-of-struct kernel-doc blocks grouped by lock/ownership (Tudor).
- Unify tracepoints into three plain-value events (goog_mba_send_data,
  goog_mba_rx, goog_mba_txdone) recording channel index, init flag, and
  completed TX FIFO channels, and switch to TRACE_INCLUDE_PATH . with
  CFLAGS_goog-mba.o := -I$(src) (Tudor).
- Prefix register/constant macros with GOOG_MBA_, drop _OFFSET, and
  rename CLIENT_IRQ_MASK_* to GOOG_MBA_CLIENT_IRQ_EN_* (Tudor).
- Split ops, ISRs, and setup hooks per operating mode (simple, RX queue,
  TX queue) via a mode descriptor table, and split goog_mba_mbox_init()
  into parsing and setup phases (Tudor).
- In goog_mba_simple_isr(), copy unread RX payloads out of shared memory
  and ack MSG_INT before calling mbox_chan_txdone(), while still
  delivering tx_done() before rx_callback() for half-duplex clients.
- Match v4 bindings: map global reg at index 0, use
  of_property_read_reg() for child offsets, and parse the mutually
  exclusive google,tx-queue-payload-words,
  google,rx-queue-payload-words, and google,rx-payload-words properties
  (Tudor).
- Use __ioread32_copy() and __iowrite32_copy() for payloads (Tudor).
- Switch send_data() validation errors to dev_err_ratelimited() and use
  dev_WARN_ONCE() for init ordering violations (Tudor).
- Use a per-mailbox name for /proc/interrupts and tracepoints, use
  %pfwP with mbox.fwnode in runtime logs, and drop goog_mbox->np and
  of_node_put_void() (Tudor).
- Drop redundant dev_err_probe() around devm_request_irq() and
  devm_platform_get_and_ioremap_resource() (Tudor).
- Add mode usage overview, lifetime/context notes, in-order TX
  completion notes, and init-violation behavior to goog-mba-message.h
  and TX ISR comments (Tudor).
- Convert goog-mba-message.h struct member docs from inline to
  top-of-struct kernel-doc blocks for consistency.
- Read back CLIENT_OUTSTANDING_MSG before releasing goog_mbox->lock in
  goog_mba_txq_send_data() to order posted doorbell writes against a
  concurrent TX ISR on another CPU.
- Format register window size mismatch in hex and keep TRACE_EVENT()
  names on the opening line.

Changes in v3:
- Update #mbox-cells = <0> patch desc (Jassi)
- Add comment to fw_mbox_index_xlate (Jassi)
- Use core.yaml# instead of base.yaml# for $schema (Sashiko).
- Use 4-space indentation in the example DTS (Sashiko).
- Require both Host and Global reg entries for google,lga-mailbox-array
  and drop "(if they exist)" / "(not present on newer IP blocks)"
  wording (Krzysztof).
- Document the 0x1000-byte stride between mailbox sub-nodes and how
  each offset maps to its index in the global registers (Jassi).
- Expand the example to show a mailbox array with sparse slots and
  mixed queued, non-queued, and doorbell-only mailboxes (Krzysztof).
- Enforce that google,mba-queue-mode requires exactly one of non-zero
  google,rx-payload-words or google,tx-payload-words, and set minimum: 1
  for google,tx-payload-words.
- Move the binding's MAINTAINERS entry into this patch.
- Fix typos in queued RX/TX descriptions ("fixed-size" and
  "fixed-sized payload" -> "fixed-size payload").
- Add ARCH_GOOGLE || COMPILE_TEST, OF, and HAS_IOMEM dependencies in
  Kconfig (Jassi).
- Change payload_words from u8 to u16 in goog_mba_{tx,rx}_msg so 256
  words does not truncate to 0 (Jassi), and cap hardware-reported
  buffer size at 256 words.
- Add top-level kernel-doc headers for structs in goog-mba-message.h
  (Jassi) and goog-mba-priv.h, and fix stale/minor member and section
  comments in goog-mba-priv.h.
- Fix TRACE_INCLUDE_PATH to ../../drivers/mailbox and trace RX before
  advancing rx_idx (Jassi).
- Guard memcpy() in payload tracepoints so zero-payload transfers do
  not call memcpy(..., NULL, 0).
- Remove unused headers/macros, add direct includes, drop double blank
  line, use unsigned loop counters, and rename platform_driver to
  goog_mba_driver (Jassi).
- Use BIT() for SET_HOST_IRQ and CLIENT_IRQ_STATUS_* definitions and
  devm_mutex_init() for startup_lock.
- Validate payload pointer when payload_words > 0 (Jassi).
- Reject init flag outside queue mode and check RX-only queued TX
  before payload size in goog_mba_send_data().
- Write TX queue init messages at index 0 (resetting tx_idx before
  writing rather than only afterward) and reject overlapping init or
  regular TX sends while an init or prior TX message is in flight.
- Add a reset_queue output flag to struct goog_mba_rx_msg so queue-mode
  clients can reset rx_idx to 0 on a remote reset message.
- Only enable ACK_INT (and ENABLE_HOST_AUTO_ACK) on TX-only queued
  mailboxes and MSG_INT on RX-only queued mailboxes (Jassi).
- Mask CLIENT_IRQ_STATUS reads to enabled direction bits and bound the
  queued RX drain loop to one hardware queue per IRQ in goog_mba_isr().
- Use spinlock_irqsave in goog_mba_handle_tx_interrupt() (safe under
  threadirqs), pop completed tx_fifo entries into a staging array under
  the same lock acquisition that updates outstanding_msgs, and keep
  software outstanding_msgs unchanged if hardware reports a larger
  count.
- Track active channels in a bitmap to reject late sends during
  shutdown, clear freed channels from tx_fifo, synchronize_irq() if
  other channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- On startup (0 -> 1 active channels), fail with -EBUSY if hardware
  still reports outstanding TX messages, reset tx_fifo/tx_idx/rx_idx
  locklessly while the IRQ is disabled, clear stale ACK_INT without
  touching MSG_INT, and write CLIENT_IRQ_CONFIG.
- Derive global register index from the untranslated child reg offset
  divided by CLIENT_REG_STRIDE instead of masking the physical address
  with magic constants (Jassi), fixing non-128 KiB aligned MBA
  instances and checking #address-cells, alignment, child register
  window size, and global region bounds.
- Drop optional-global CLIENT_NUM_MSG_REG fallback to match the updated
  DT binding (Krzysztof) and map the global resource once (Jassi).
- Move IRQ setup/request after buffer/lock initialization and right
  before registering the mailbox controller (Jassi).
- Move the DT binding's MAINTAINERS entry into the bindings patch.

Changes in v2:
- Rename binding file to google,lga-mailbox-array.yaml.
- Drop generic "google,mailbox-array" fallback compatible.
- Add "google,tx-payload-words" property for queue-mode TX message size.
- Remove unused labels in DT example.
- Drop "dt-bindings: mailbox: Don't require #mbox-cells to be 1"
  (handled by deleting old mailbox.txt and updating dt-schema).
- Drop "mailbox: Simplify circular queue math with mod arithmetic" and
  "mailbox: Add support for mailbox controllers that can queue".
- Expose a mailbox channel per TX queue slot instead of adding
  `has_queue` to the mailbox core.
- For queue mode, read `google,tx-payload-words` from DT instead of
  detecting TX payload size on the first transfer.
- Match "google,lga-mailbox-array" instead of "google,mailbox-array".
- Move MAINTAINERS entries under GOOGLE TENSOR SoC SUPPORT.
- Use guard(spinlock_irqsave) and scoped_guard(spinlock).

Douglas Anderson (4):
  mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
  mailbox: Find a matching mailbox by fwnode rather than device
  dt-bindings: mailbox: Add Google Laguna MailBox Array
  mailbox: goog-mba: Introduce the goog-mba mailbox driver

 .../mailbox/google,lga-mailbox-array.yaml     |  274 ++++
 MAINTAINERS                                   |    3 +
 drivers/mailbox/Kconfig                       |   11 +
 drivers/mailbox/Makefile                      |    3 +
 drivers/mailbox/goog-mba-trace.h              |  115 ++
 drivers/mailbox/goog-mba.c                    | 1189 +++++++++++++++++
 drivers/mailbox/mailbox.c                     |   20 +-
 include/linux/mailbox/goog-mba-message.h      |   96 ++
 include/linux/mailbox_controller.h            |    4 +
 9 files changed, 1713 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

-- 
2.56.1.987.g2ec0ab4260-goog


