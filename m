Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8890606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1eRK/0Xx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=sLnBeNOu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=p5FXQEiv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=; b=1eRK/0XxCsi87i4ImEVO9cL6TI
	DprniqWCTg+MNuR9dHuu94RvD0ZPcmq6IXsDqvIRPaKt3y8rt95kd7us1VccCJwh0C21YZEK5tHl2
	HzjWWNHHeVBLhV2Fw9tnJXtN3Y2Ei7XxDGMG+gktHQBKqL3vBt01YTf3wvAQP4rcgYQbWY30/1lV5
	aUTXHCed/5ai7MynAdlt9j+8DBagNyqc/S6StVGSHw4jupcHBtFRog2V+mOs6XXYYvYFO2x8O2oqD
	Ci8rc3QMDDw2FLKiT6ITWOmnuMvWJKi+GHLmPSG9KOQG7aEW3xqE4OJAWqoeapWTykXgNaw8IKqVo
	yizNJtXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivS5-00000005xJs-2NSj;
	Wed, 30 Dec 2026 15:18:57 +0000
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivRz-00000005xG8-0D1z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:18:52 +0000
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643930;
	 b=zDCr70eAqrOxS3vOEZSkFgvcYEIld0Sdt0fmg78+OG53ijhk9KfcMSqxjniCXomeIUCqfEitcw
	  IhKJO6XdYZGZC3BfTM7ABz6kvnI2kTt0zF4j0RI/v7rtx62NRUJzvlXw/TdBAon1VZBNJ5i9Ch
	  twAAzgDCwp4s+olS8eXsFo8QadaqB1YlIUjhZxCuzAOuso6CTL/27JmQtk9g63PJd80noNDhWt
	  Wl95EYpTobYKPcfvlBd4uOvaTGmlSO8/0eQ1eNgpuAxmLu2NWSAd5KlAkms/Of4MbJSo5cvCNg
	  TOwWIMIMKT0/jpUiPsAWtEQ9Xabd0MYql/HbOYxcJWtmYA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643930;
	bh=WebkGy7xaCEDSoxJ1HfkkJ8fA4XJ/En72LYJ2UG4NVk=;
	h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
	  Subject:From:DKIM-Signature:DKIM-Signature;
	b=ICJQrXH2x4hmpjvtfu8FDTch37JLnpGDcrgs6L6sexVBrJ2mH5/cox5Y/FVheJZN9n9dzfiusn
	  m0nhLrzA+2Xy5Kfbii1+9OAlkt95QGQW31ASZzodDKSNFHelU4KqCy84DJQFOX0DbttkAkClzy
	  aRTj8oVSmk0peZDaoHPJx26l7Etyv9tQ5VdwdfS4yYW+9+IzzORGVXy99+xWKClWP6mWBab5wO
	  K+yGBpzVKgvDU9ael2lyXJZIJJZET5gGBO8WGzY4bnjVb6rFyQ/FAutTepl7LGPToZ94rO7CU1
	  UtiL32MiDlKdA5ctNOgtKmcMhmiNdXb5qrkSsYFxw+YDNg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:List-Unsubscribe;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=; b=sLnBeNOuFp9y64LOz+/wC+n4+v
	vdCOHUGQon0LYCxBBcJX3KwPTP4LCxmiQvgE49amKVDR1ehFUWwbuJHmMHCImhGoYnSqv1TrpwVqi
	Tjpee4Kp22TbUkJ39RSPOFew7AliJovIJjMAm6QArcuLwCp/mwxh3on80Yd+73MjWuU8=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRo-00000002KVU-3t7J
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:18:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=oCIyL/Nw+KgZDTo9rBp8x5h97Nxs3G586TgAhJ7Ur2E=; b=p5FXQEivQpFcMa0oW2KpbXvni/
	FWhU0anUe5+LVkqqHTuhamB8CshRxUP8nhbLYH0qnSZBICsGhrhHot3fky0Jmzslo9AKJ8igP5lhr
	DIQSCZyElMAZjiyFI3RCWsLZESBJMb/wdltyK7xRxt7J4sVlEYmsi5P8JUR1ZqCiNmEI=;
Received: from [87.15.232.140] (port=64769 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRe-00000000IDe-3oyW;
	Wed, 30 Dec 2026 15:18:30 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH 0/2] Use non-blocking mailboxes for i.MX remoteproc IPC
Date: Wed, 30 Dec 2026 16:18:21 +0100
Message-Id: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQrCMBAG0KsM37oDTSwp5CriIomjjvRHkrZES
 u8u6vJt3o4iWaXA044smxadJ3gyDSE9wnQX1is8wbbWGXtqWcfKY9AhzpXjewvDKtyb0Lnkepc
 6h4bwynLT+lvPl7/LGp+Slm+F4/gAX8NDXncAAAA=
X-Change-ID: 20261230-imx-mailbox-byvalue-71a46c676c46
To: Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ming Qian <ming.qian@nxp.com>, 
 Zhou Peng <eagle.zhou@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Shijie Qin <shijie.qin@nxp.com>, Hans Verkuil <hverkuil@kernel.org>, 
 Andrew Davis <afd@ti.com>, Beleswar Padhi <b-padhi@ti.com>
Cc: Peter van der Perk <peter.vanderperk@nxp.com>, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2277; i=francesco@valla.it;
 h=from:subject:message-id; bh=WebkGy7xaCEDSoxJ1HfkkJ8fA4XJ/En72LYJ2UG4NVk=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmCvsPWEk8s5Q86ejn1yyqvfbjGlHG3Y0HdYvuai3Kq
 J6+8jBPRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCREz8Y/uf+umZqdti/ZOFu
 /UP8KTaT+SQDXn4LmjzpVM6jifzvo1MZGQ4c+HHvaoRU9eevL5ycOae8mBBp4JvWsWFyxLtS51+
 zYjkA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 77e704acdef80cfd2842c2535ee9d7e0
X-AntiAbuse: ID - 77e704acdef80cfd2842c2535ee9d7e0
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xivRo-00000002KVU-3t7J-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_071851_241339_E7D5595D 
X-CRM114-Status: UNSURE (   9.73  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The imx_rproc driver is currently the only one that uses blocking
mailboxes for remoteproc inter-processor communication. This is fine
for current usecases (i.e., mainly rpmsg), but blocks the introduction
of others (e.g.: virtio-can over remoteproc) that expect their kick
operations not to sleep.

Since the generic i.MX MU already transmits a single u32 per transfer,
align its interface to the omap mailbox driver and transmit and receive
plain u32 values instead of pointers to them. This allows hassle-free
non-blocking operation of the imx_rproc driver without the need to
introduce additional overhead to manage in-flight memory.

An *alternative approach* would be to add an optional mbox_send_u32()
- or even a generic mbox_send_value(size, val) - method for mailbox
controllers and use that for both the imx and omap cases. That would
probably be cleaner, and avoid the 0xFFFFFFFF / MBOX_NO_MSG collision
on 32-bit platforms mentioned in patch 1, at the cost of an additional
API. Let me know if someone (including the TI team) has a preference
here.

Note that patch 2 was submitted with the same goal - but a different
solution - as part of [1]; since then I decided to rework the mailbox
side of things instead of doing allocation in the kick path and thus
sent it as (this) separate series.

Best regards,
Francesco

[1] https://lore.kernel.org/linux-remoteproc/20261102-remoteproc_virtio_map-v2-9-26b300e01c62@valla.it/

Signed-off-by: Francesco Valla <francesco@valla.it>
---
Francesco Valla (2):
      mailbox: imx: pass u32 messages by value on generic MU channels
      remoteproc: imx_rproc: always use non-blocking mailboxes

 drivers/mailbox/imx-mailbox.c             | 18 ++++++--
 drivers/media/platform/amphion/vpu_mbox.c |  9 ++--
 drivers/remoteproc/imx_dsp_rproc.c        | 10 ++---
 drivers/remoteproc/imx_rproc.c            | 70 +++++++++----------------------
 drivers/remoteproc/imx_rproc.h            |  1 -
 include/linux/mailbox/imx-mailbox.h       | 37 ++++++++++++++++
 6 files changed, 79 insertions(+), 66 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-imx-mailbox-byvalue-71a46c676c46

Best regards,
--  
Francesco Valla <francesco@valla.it>


