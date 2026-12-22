Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16A7606A6AD
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xcQy+xe9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=gZVY5bxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vbaIY4JmNh52OlxmQNelwfNwNxdVPIBmtuqCh5sb47g=; b=xcQy+xe9XyUwIIPD7XbnI70JAF
	HwpGGftpdCJqxlHFACHpIFLj/9AAIe1dYRg9wCXk2OoJBWnFRkpfE1ngJxpy1J6D9+uu4XHmNcso7
	6kSy181s+9w71FMgEHdISscgdkBfM7bGaA3PSSn39aiimWSVQYC2d7GXratpjKMZL6MNVExP3L495
	8vGqpCjIKNVKAJ6rCAJYtw/fE9e94gfPNRsP3JyF+bfHyngsuWT5JxjS/atOdlOlS+fLHjB6XAe8U
	uEx9UF9IXrlXAs/Fp3jqQb2s03NTHmTaaGRbKImi2EWGY1BKuy52n6vlBFoloFz6TVYZdQat7JUtz
	75pC4rwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2je-0000000B4NW-3h7F;
	Tue, 22 Dec 2026 16:29:10 +0000
Received: from lx20.hoststar.hosting ([168.119.41.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2jb-0000000B4Mm-1IGB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:29:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=vbaIY4JmNh52OlxmQNelwfNwNxdVPIBmtuqCh5sb47g=; b=gZVY5bxXMvDs5Rx8AnkaeBp7go
	pLMNYz8oF9dremLkvXprqTg30nY+cczCGxjCBeZ/Yxs3f9NcSPec33d70PCNB2SwHoRpE/w95DPHP
	rma+ZhbVKVCSuaWUUNGBtdUrSWL8m3KhD17va42T846RHsC8oGlI4Yycg6sy/lDpPjII=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:55464 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg2jW-005SpA-NH; Tue, 22 Dec 2026 17:29:03 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 17:28:56 +0100
Subject: [PATCH RFC] media: nxp: imx8-isi: m2m: remove the start delay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-isi-m2m-start-delay-v1-1-3ef9785e9273@emfend.at>
X-B4-Tracking: v=1; b=H4sIAEelKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3czcCgtdoDLdXKNc3eKSxKIS3ZTUnMRKXXNzc9OklBSDtGSDVCW
 g9oKi1LTMCrDR0UpBbs5KsbW1AG2AMWJvAAAA
X-Change-ID: 20261222-imx8-isi-m2m-start-delay-7775bdd0fc0e
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Matthias Fend <matthias.fend@emfend.at>
X-Mailer: b4 0.14.2
X-Spam-Score: 
X-Spam-Bar: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_082907_674374_97E11154 
X-CRM114-Status: GOOD (  13.60  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  When starting a mem2mem transfer, the driver sleeps for 300
    us between clearing and setting READ_MEM. The delay has been there since
   the driver was added, without an explanation, and I couldn't find a [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [168.119.41.54 listed in list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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

When starting a mem2mem transfer, the driver sleeps for 300 us between
clearing and setting READ_MEM. The delay has been there since the
driver was added, without an explanation, and I couldn't find a
requirement for it in the reference manual.

As every frame is started this way, the delay limits the frame rate.
Without it, converting YUYV 1920x1080 to NV12 1920x1080 runs at about
214 instead of 196 frames per second (+9%).

As it seems to work without the delay, remove it.

This was only tested on i.MX8MP.

Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
This was only tested on i.MX8MP. Removing the delay seems to work, and
no issues happened in my tests, including the mem2mem test tool [1].
The tests were run on top of the series "media: nxp: imx8-isi: fix
various issues" [2], as the test tool otherwise reports the issues
fixed there. But it is unclear whether the delay is required, for
example on other SoCs or in cases the tests don't cover.

As the frame rate increase is significant, it would be worth checking
whether the delay is really needed. Can anyone confirm, or does anyone
have more input?

[1] https://github.com/emfend/isi-m2m-test
[2] https://lore.kernel.org/r/20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index 6aa760ce36053c63c4f48d337ba3d99ed1e1ce80..498c6e47838974ba3f19364d2aeeb38d924dea1e 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -86,8 +86,6 @@ void mxc_isi_channel_m2m_start(struct mxc_isi_pipe *pipe)
 	val &= ~CHNL_MEM_RD_CTRL_READ_MEM;
 	mxc_isi_write(pipe, CHNL_MEM_RD_CTRL, val);
 
-	fsleep(300);
-
 	val |= CHNL_MEM_RD_CTRL_READ_MEM;
 	mxc_isi_write(pipe, CHNL_MEM_RD_CTRL, val);
 }

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261222-imx8-isi-m2m-start-delay-7775bdd0fc0e

Best regards,
-- 
Matthias Fend <matthias.fend@emfend.at>


