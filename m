Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C48606A690
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wlkmqwsh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=MVXzV8Qh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I0L7QMv5N0IhWses0Nh7SYBwp8BVI4emz48vlbO7ISs=; b=wlkmqwshFuFeOaR4r2+gs3VOwN
	karUpHpNv3RfD3J3dM6Bci+aMekA82jkdD9B0nrBpkXJjb8m/Ij1nJN1o5OiWbfhrbJ/AWNDjV+jG
	eNmp9HiPj6bl0TNbJNMDv1m4jzUzzGkt30TjI1pKxQRKB9x6I3VkZWPRbkOF/3lG6jBRBjstzRyjw
	kiJw0l6Z8j0fg2K7i7E9bM6BwlGa4bceFr9gKv7KHTgoIH4uKBZvwM+3XRtD0ftA+Oxcai08co1LU
	8NiBD7tzHb3aAdtPVA8HKTHwJFo7w/8e1MNtpgTUkZfD3dUj6YCbrUb1u5F/1+xczb+hq7VWEfpIf
	uaymzoDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Om-0000000Athc-1MlK;
	Tue, 22 Dec 2026 15:03:32 +0000
Received: from lx20.hoststar.hosting ([168.119.41.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Oj-0000000Atf9-32GV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:03:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=I0L7QMv5N0IhWses0Nh7SYBwp8BVI4emz48vlbO7ISs=; b=MVXzV8QhB7DXJ9EF89Rr/8oG8t
	1oFnprUb/9HDVBnKATvYFQWuAndJwk7nAuLZ8ZBf+VB8zeV4tCRZ1STI7E4GwSBPV7jrwJTsc3b+5
	uP6h5j5ixlfrGLzk30sdgW7t2MFSW+f427D/IKngNDMGJsvPAAuXl8T9C6zFKS4JFLrI=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OS-0039st-OZ; Tue, 22 Dec 2026 16:03:13 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Subject: [PATCH 0/7] media: nxp: imx8-isi: fix various issues
Date: Tue, 22 Dec 2026 16:03:10 +0100
Message-Id: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC6RKmsC/x2LSQqAMAwAv1JyNqCRun1FPNQaNQertCBC8e8Gj
 8PMZEgchRMMJkPkW5KcQaEqDPjdhY1RFmWgkpqKiFCOp0PNcJWHE3aeW9dbu9p6Bp2uyL/QZ5z
 e9wMqPNcQYAAAAA==
X-Change-ID: 20261222-imx8-isi-fixes-8ce7a955f53b
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>, 
 Dong Aisheng <aisheng.dong@nxp.com>, 
 Stefan Riedmueller <s.riedmueller@phytec.de>, 
 Guoniu Zhou <guoniu.zhou@nxp.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christian Hemp <c.hemp@phytec.de>, Matthias Fend <matthias.fend@emfend.at>
X-Mailer: b4 0.14.2
X-Spam-Score: 
X-Spam-Bar: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_070330_085911_D73A52BB 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  This series fixes several issues in the i.MX8 ISI driver,
   mostly in the mem2mem path. I ran into some of them while using the mem2mem
    device. To test my fixes, I let AI create a test tool [1], which checks the
    output byte by byte for many formats, sizes and controls. The tool found
   eve [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [168.119.41.54 listed in list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Spam-Status: No, score=-23.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes several issues in the i.MX8 ISI driver, mostly in
the mem2mem path.

I ran into some of them while using the mem2mem device. To test my
fixes, I let AI create a test tool [1], which checks the output byte
by byte for many formats, sizes and controls. The tool found even more
issues, and this series attempts to fix all of them.

I couldn't find documentation for some of the IP core behavior
involved, so I tried to figure it out by hardware tests.

One limitation remains: with odd widths, the channel doesn't write the
V sample of the last pixel of YUYV lines (see "media: nxp: imx8-isi:
fix pitch for odd widths with chroma subsampling"). It might be simpler
to avoid odd dimensions altogether, but that might break existing use
cases.

Tested on i.MX8MP only, as I have no access to other SoCs with this
ISI.

[1] https://github.com/emfend/isi-m2m-test

Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
Matthias Fend (7):
      media: nxp: imx8-isi: m2m: chain channels only once for all contexts
      media: nxp: imx8-isi: fix chroma plane size for odd heights
      media: nxp: imx8-isi: fix pitch for odd widths with chroma subsampling
      media: nxp: imx8-isi: m2m: limit processed frames to 4095 lines
      media: nxp: imx8-isi: m2m: fix chroma with vertical flip and odd heights
      media: nxp: imx8-isi: m2m: reject horizontal flip with odd widths
      media: nxp: imx8-isi: m2m: honor data_offset of source buffers

 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  1 +
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c | 64 ++++++++++++++++++----
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 20 +++++--
 3 files changed, 68 insertions(+), 17 deletions(-)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261222-imx8-isi-fixes-8ce7a955f53b

Best regards,
-- 
Matthias Fend <matthias.fend@emfend.at>


