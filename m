Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26126606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dajLuS4E;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pFuKw5Np
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sWGCDcvDvrOMRcSLiREgndmqgtFjvRn6ULB6psz9ErA=; b=dajLuS4EkB+mg6cFMspR+YPmDB
	95Anmwpzcmeojk5AqsXz6XrBrH74Xc1jaAnkUwsBjExuSshs4/t0bXfgEcDyGSgKq+oFWx2vcKtHz
	s3/UvooRKgzYGjSJYWQLJD9uVQSGfY9Fl34r/z/7LlUes9peF1h9iUSfyPRktCXF5+eLzTl6Hv24y
	4NluEo+GWqcowPap0f2JB/BOoPjxGCBAIRWPHzWDcvtmjMgbObR1BkD4ffCBi1sHi8WcJcdL95g07
	95i0y9xmA8lk2S7EcfWVLL2nFRYuFML4RzhaPePugEqZTUkzM8uhziKMC62cc/I91dOlofh54ftB1
	fgic6E2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGu0-0000000C0tC-0jSM;
	Wed, 09 Dec 2026 12:36:08 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGtw-0000000C0sl-0ooq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:36:06 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a42b34e930so842480f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796819762; x=1797424562; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sWGCDcvDvrOMRcSLiREgndmqgtFjvRn6ULB6psz9ErA=;
        b=pFuKw5NpflP6RO41jkW2wDmJlSw/vTVOFDgQ1+HxtxiaLLV4bEL4pQymvTFvHLtzKb
         XfIHMiiG4w+wlTKYOCoIXQQf0es6cmzTwEx87yrZC+wSCKjA/jS9FesdBl7DkKTattWX
         QqZX78xkzcjeXqEKdCf5u+AGXzu4H3f6mxd/XhRxBJMihqJsXAJBcG5LsUyt856scClZ
         lWmiKsL52ldrr2ObqcPKUO7zHTJxlIgBRciOyKFVHvu66TNbBoAszze81FdazF7TIi9i
         QLReZ5IsurOWCM6qQfZclE0B1onl8o/LTEUC/gahoKbwhiAqulUQHx370NF8zk6/eCa9
         H3Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819762; x=1797424562;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sWGCDcvDvrOMRcSLiREgndmqgtFjvRn6ULB6psz9ErA=;
        b=bpYBgo1GIPriizmU1CJfpDcuS9grHd90ZQ8EoYifRH7vnqDKLdMbdHLGOBahzMPCVX
         q865ME9DCsTfw/pfo/YAl/9SgC1JWqBUDTuGXkAprxLU3q6XXTKCsGsYHaE8ELwS1WxZ
         AtaG++yYxaGwCvseI1vQmAJ+nIqN9n44G6bd8HcnjvFSwNhBMCFGMgPIE3JXp9QP6C5Q
         LREDOwYhD9ooxzsifhunX5ghsIZqDieHytwYqa6mku9wf+83oy20el2Q6LGKYkt7xFO6
         2fPX2rT5etNlarj1Skqnpddlk908RwVCR8SxRSTLjaOtpdw8+My5XNhoprB4lcdloZ4E
         Mp+Q==
X-Forwarded-Encrypted: i=1; AL+hErG0kRDL541bHQuOrFTRdnMMX5NwjuAjGNbxQe7Xjzi/LnnTZWWfGRCkVGlccjV7lUbiEOYWq2qpYvVdYNXTEfdH@lists.infradead.org
X-Gm-Message-State: AB4q+uEbQpwt3T5bCGdyy46vb+ezm53Q2SnllWsNktXSj6Gf6KjuLNEG
	BsqUwUhb4xFoRfd106gPIa+IebMa5HbBY7mr930DxfrMzb2eL6VHlWswv+sj10K/8N5L/9JoIxj
	+G9L9
X-Gm-Gg: AZFdTZdNea+y+5EPsXPPDWD1ThcSTiNKpsMaxi7S5soAPScMnjoNcNGIEXTZRF9jCDu
	EtxgMGk70sQcb7nvDbeNInW7orBH0buoC6fNem5wWld5pFR16IfDLXhneIF/v0i5VDgYF/yP+uQ
	zfYxBwbLtTfyz6pO2i4rXrHBYlOTufrPlaEgTH/Tv0/er+ipHRqm46J9Wx5KkiasnAxmrdGikNx
	s6zs2CC4oppQGXcV/yHWl2hc253IrUrGviOxQKLcHV61muZzzRC2BYonWvPkw0SkbksVB6dfSAw
	4PEIL2HwKP7xXAwErJS22sL6PvbIRy8ssjk1DWwOfnECafuuZHckNG3fXt14ZKkGzfBv/NEuu3a
	cYSE4qBvGgbTVIamZL+FRYiy7iTMQaODWSSv9ghVs8sFf7AxTl3KOc1s2W9ZEaGEgWFqTXJyD8E
	69yLUNhz2ZkydH8r33ZMz5ROI2mVc44bYMoJ3nTLGmoNFbZuyf0aAHDv9ZIffX8U7V4V3yGENKD
	BSAYgUEwF87VhZstN5G4/Rd3RbYNDKZUMjiPuEIUtHAbGfLFIY9qoEhWtKR5TcEfm98Y8u3+sLg
	hnKxyL+FHSjzn3zed0oAyE0pFa7rWt5wse9ZCdjkBNs4Gk69okcYybsXqWqKjw==
X-Received: by 2002:a5d:59c3:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4e0427bd9c7mr4680805f8f.3.1796819761964;
        Wed, 09 Dec 2026 04:36:01 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:c12:13d0:d044:639a:6f37:da3c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm6392377f8f.2.2026.12.09.04.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:36:00 -0800 (PST)
From: Nicolas Belin <nbelin@baylibre.com>
Date: Wed, 09 Dec 2026 13:28:11 +0100
Subject: [PATCH v2] firmware: arm: scmi: Mark P2A channels free at setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-nbelin-scmi-p2a-free-v2-1-d2c059a25136@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAFpJGWsC/4WNTQqDMBBGryKz7pQkLSpd9R7iIj+TOqBRkhIqk
 rs39QJdvgff+w5IFJkSPJoDImVOvIYK6tKAnXR4EbKrDEqoVirRYzA0c8BkF8ZNafSRCGXfOW1
 FZ7VvoU63SJ4/Z3YYK0+c3mvcz5csf/ZPMEuUKG6CpDXO3x09jd5nNpGudl1gLKV8Ack4GiK7A
 AAA
X-Change-ID: 20261208-nbelin-scmi-p2a-free-187dac07caf6
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 clegoffic@baylibre.com, Nicolas Belin <nbelin@baylibre.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_043604_277204_21840E03 
X-CRM114-Status: GOOD (  12.63  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The platform only writes to a free P2A (platform to agent) channel, and
the agent frees it after reading each message. Nothing sets a channel's
initial state, so it can start busy and never be freed, and every
message sent on it is dropped.

The agent owns a busy P2A channel, so free it at setup. A notification
sent before that is lost, but it is not delivered today either, as the
channels are set up before the xfers are allocated.

Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications message processing")
Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
---
Changes in v2:
- Clear in the core for all transports instead of in the mailbox transport.
- Mention early notifications in the commit message.
- Link to v1: https://patch.msgid.link/20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com
---
 drivers/firmware/arm/scmi/driver.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firmware/arm/scmi/driver.c b/drivers/firmware/arm/scmi/driver.c
index 7af096ede1b4..efac4265f9cf 100644
--- a/drivers/firmware/arm/scmi/driver.c
+++ b/drivers/firmware/arm/scmi/driver.c
@@ -2878,6 +2878,9 @@ static int scmi_chan_setup(struct scmi_info *info, struct fwnode_handle *fwnode,
 		return ret;
 	}
 
+	if (!tx)
+		scmi_clear_channel(info, cinfo);
+
 	if (tx && is_polling_required(cinfo, info->desc)) {
 		if (is_transport_polling_capable(info->desc))
 			dev_info(&tdev->dev,

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-nbelin-scmi-p2a-free-187dac07caf6

Best regards,
--  
Nicolas Belin <nbelin@baylibre.com>


