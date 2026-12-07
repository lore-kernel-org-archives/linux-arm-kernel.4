Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B953606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j6gnzn9W;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HApX/mjM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=; b=j6gnzn9WBpGqlkdx5uSonahU6M
	7dxh2UjkRAW8q3mUNzvBdOfmkrdMQDtALeNxycAbP1oNVGdBl5Oi47oLJI//sVpKOWzPzpDaixiK+
	Bm84jEkRFgeK8TNB5oYmiRzr4RcD/8oSb9KgZE5+Ueh9/kBUWsN2LC7WkSGC5YRggq+VZuLxzmNzi
	/3cdo8UyMgpFCOfDwp2+3Mx99S+x9vQh/Cdxgm4VrzxqwFbi5qWwb7GjkXgzrFPApasJYgaFCHlGU
	dxSQz5sCxTNtz56Jwe1vxPlVvHF8yiT91NWvUm0htLLEfCaU+zWn+G6Kgj6BoKpexNn02/CrSZ23l
	3GUSuX2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah3U-00000007cjw-2XpJ;
	Mon, 07 Dec 2026 22:19:32 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xah3Q-00000007cj2-3qID
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:19:30 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3869f03af6aso375536eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 14:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681968; x=1797286768; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=HApX/mjMM30F1DTWWTHJJcya22FgMUlV3dFNImLy75pfjSVlQal78bzNCxKFL7o8Gn
         D/mdg9AJ/PM9v9+WwK6Q351u3/LZR1pKkI2XbeN7OBBMqzNnyoLXdyGFWHW7PgfFXMkh
         oNhWBp9Ub/qwraqP3vRaj2dccyzWhwoTQ6CRA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681968; x=1797286768;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=gdgxUfd3z2uV/1s+xY9uxdONK2B62V4en4SxsXb4qYYL4oMibVxFN/mqCHVDuXop6l
         xaSS6ei9B4ZLCqrM0OoWNNCXN7sIkxfOE5UQZBKZvC2yioOLiZhtsVq+Xw3LBuea2uKe
         C039xLK4YIiyHLvwahRBrWNlPQw6hOnRWKrenstxYjpiQjEcNVx4VQQ27tMOp0uBmsnm
         UMJ4H444Jqy7KSByEoVubAx6Rpc5Al5WarEOFN5LQjzhfXmA8lRE111T1AjkC8TceDWS
         weKnGoCT72POCCaIh1qX2pBJdjub8DGKhaDVp2MirfJtS0i0QP1V4GO4dNrt0tbjVRjJ
         ADzg==
X-Forwarded-Encrypted: i=1; AL+hErE8n1XMVO1zeImErsF4kLTOI8oJAFWjSUsSXGp87nZbCCmY0Wpw/sUHZtqCrPBXQyudq7CUMo+RDI1n3j0nOq3s@lists.infradead.org
X-Gm-Message-State: AB4q+uFBuhvJo8xKAA1pAeX6gfSN+XYJWErHpauJu7XS4U2w6zyx5BRg
	CvWQCnYVVRVNS68jLObPfZKrKL02E+f1ubfsNdhnRHCOlBRnirh8tH7hRlhcHeFpxA==
X-Gm-Gg: AZFdTZeS+fyzxrMsDPhqOryl7seqQ/Iqs9hRNw+8FILzI91X7PFXQhlvjxr2xhULHYW
	QtUyK0VNzgT32SM/sJSolfkiuwEd6xU5/cc8zgQp7VA8CvXUOVMKg3npK3Q72c3HRosvmjGUiDV
	XqSMMFUZjNKemRVBGPmzY7KJSktQoN7oq5C06AXzNfqI6NV5XUggaD+kSTCo696RD0U71jHtUBJ
	eKWIJ7rssPgeStSmKUVMiJNCopb6zOSFZVqNuW51vx5q4G6byXF3nZFd12zjcyvhyb5PGe8uYLp
	K6ee4oWdO3rF1n4NCEnjw0Ju2nIURWbXQuSe4nMyd0K8LOLHT5fzvlub/TtwJy+v6o0gIFaySet
	RMpXi6x9qgWCkLRM5WBpX4k46l96lVKBVrzS/g4y5Wes3enshT5sf/U5kE2Kl7whSq18q5a1ye0
	ztL+m1sL5XVFPxJIFDooMPO61XK/UlTYKEGcdzBWKVzjvbGX5WvbxfH69C20rFHqnLPw0vjxISS
	qqhkAmFaJ5768Si2UPHvvJTjSDv0YKkakXEmIhhqWfXHXa4dZxKIMLbn9COnIyrKzHhvmTdr5UW
	zeQPhXrnic4mYsWA4azil5VIyocf8eqc3PGvaGq/Fe2l7FBlzdUn+NTt/ULzOqE6rS7jK1T+x5M
	IAiUJXihdEDav0qI=
X-Received: by 2002:a05:7300:d20b:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389abe1baf3mr788847eec.13.1796681967740;
        Mon, 07 Dec 2026 14:19:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:26 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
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
Subject: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Mon,  7 Dec 2026 14:17:55 -0800
Message-ID: <20261207221902.1761867-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_141928_969905_64A89517 
X-CRM114-Status: GOOD (  24.84  )
X-Spam-Score: -2.4 (--)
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
XL (Mustang) together with work-in-progress Laguna CPM, pinctrl, PCIe,
and RTC drivers.

Links to previous versions:
v1: https://lore.kernel.org/r/20260714222338.2965707-1-dianders@chromium.org/
v2: https://lore.kernel.org/r/20261023235408.3063350-1-dianders@chromium.org/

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
  dt-bindings: mailbox: goog-mba: Add goog-mba mailbox bindings
  mailbox: goog-mba: Introduce the goog-mba mailbox driver

 .../mailbox/google,lga-mailbox-array.yaml     | 269 ++++++
 MAINTAINERS                                   |   3 +
 drivers/mailbox/Kconfig                       |  11 +
 drivers/mailbox/Makefile                      |   2 +
 drivers/mailbox/goog-mba-priv.h               | 171 ++++
 drivers/mailbox/goog-mba-trace.h              | 187 ++++
 drivers/mailbox/goog-mba.c                    | 796 ++++++++++++++++++
 drivers/mailbox/mailbox.c                     |  20 +-
 include/linux/mailbox/goog-mba-message.h      |  65 ++
 include/linux/mailbox_controller.h            |   4 +
 10 files changed, 1526 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 drivers/mailbox/goog-mba-priv.h
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

-- 
2.56.1.987.g2ec0ab4260-goog


