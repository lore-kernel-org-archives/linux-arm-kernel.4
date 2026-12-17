Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A785606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vV9O1DUy;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oui4HS4e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c6k4OfRcPLeI3bM/QrxIqoi49PyT+zObPopNsP0jvd8=; b=vV9O1DUymGfwxA
	Jn08sFwNcJyrCvq38WzhMNpjneIHOGEQaB9fMGWk0EzTaWwRViqHT1BMyylzG6+fGOTG4jld1glG0
	lWWde+XbSHY67zvPFNEXi3Dce448GoEQqFQh1wnaXISscQFvb+MF98ZYM1adsAQchLDr0gI4FqPtQ
	Z3/Tm/QPTBOstSYRPU2I8uqiZNfHhfqmfZtLY1j1uyiw+4JxCupmsB5QODcKP+xBtNBdfCWVOdssB
	b5xfezaNPFRwTMTY8tCeGBfBKDCOlcn0REgMX5pCXjWPvp2ORF/85agK2mrO2/TPz6zCF48lPbQh6
	peHAVDkGUfjB8lDHw//w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJGS-00000000T5A-20h0;
	Thu, 17 Dec 2026 21:43:52 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJET-00000000RcC-3l75;
	Thu, 17 Dec 2026 21:41:56 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 70DEE2E9;
	Thu, 17 Dec 2026 22:38:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543537;
	bh=Dv8ZxbU2sndoHqlu8cgPaZKJsh16pUN1m8nj8N8t2yY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oui4HS4efnxKrYjjbBiH5H/na/f79UAwv8qhIL1NqZQfeo+Gl/xjmsGSNgHya+2nG
	 z/bpQsYQECTiUGZcfkyijWsMmForaVg+nauHnBU5scGS6uvn+Z5YfZ0tlvt1MxzWu4
	 DgAeWouUJyU5sUzYWJMnbQUCEQsOh2f8rOWZ0XJI=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:38 +0000
Subject: [PATCH v2 14/16] media: rkisp1: Disable resizer stream before
 capture device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-14-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1340;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=Dv8ZxbU2sndoHqlu8cgPaZKJsh16pUN1m8nj8N8t2yY=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcSmb4NcpMygc2yh+9trr3zhfgaRzY6a+We8
 vlN4jeYPu2JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEgAKCRDISVd6bEV1
 MrugD/4pkFEXS45BmR2O+NatwPS52BD73rdNbi/mNZ3rM6Uq+4EK72JObmiRA78hrmAAhDISNpg
 D4GKiJoewrLyo3JPh82Mnv2peSWPTe1LwxyYHscJF4TCqNL1hyBewfNLFNuMMlQ7wonLB6qsFir
 vKq3e89e4HhjfwX+B5rL0vfHj0BdnztZD48HD0jsQx8herqqjT2V31Pn/bpLwbrpQfVf24z18cb
 F3FZeueJSUZxRyw4Jm4Bu9ikbERlFidAa0uvVKoN9xPSwH6oSpjrAjw++Jzh0t0t682iVwTx5ty
 dWsCGPsYcwvBlGd2nQ0gklKMSLQG1p03mrQ6dWl+JM9ZL4TIQyFUolGuLt177mrbWQImPixiqV9
 oNhpbyg9rF8XcvSQ5iWzbieMKfxWoiSiOawZ0aK2RZPwfohh0VZL/mJJCoUN6Ni8FeYfIZHpbC8
 v4FIOHjemQ9iWjWwC5qojY3ehN9XYETZn/rq6BIjK8cOCYwbtNtE0Qh6g67yuC3XfOTQY1XQhoB
 OeO3lN1nIgBXSuVzuCXaBPX3tNx0gBOCgsLNzp/3KsE4OAsTURqNcvhrVaVW5dG+y9RN4jkQSBB
 o8eRrmCXOKi7ACISNHE01GLQeEQ5pzWWGu0Xqp957DOcjVM4svImH1NvYUPJq6XTURwAEvRgiIr
 UtINwzYGN7NmiKA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134150_162107_FC56AE7E 
X-CRM114-Status: GOOD (  12.62  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In rkisp1_pipeline_stream_disable() the current implementation
calls rkisp1_cap_stream_disable() before sending the stream off
signal to the resizer subdevice, which will make its way down the
chain of subdevices to the sensor. This means that much of the stop
operation happens whilst data is still being sent to the ISP. Switch
the ordering so that the stream-off call to the resizer subdevice is
made first.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index 84d66da484df7cbc29700efc433b1271d594ff78..3204f5afe3bbf1a5de88d57b50a120e716b1345b 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1066,9 +1066,9 @@ static void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
 {
 	struct rkisp1_device *rkisp1 = cap->rkisp1;
 
-	rkisp1_cap_stream_disable(cap);
 	v4l2_subdev_disable_streams(&rkisp1->resizer_devs[cap->id].sd,
 				    RKISP1_RSZ_PAD_SRC, BIT(0));
+	rkisp1_cap_stream_disable(cap);
 }
 
 /*

-- 
2.43.0


