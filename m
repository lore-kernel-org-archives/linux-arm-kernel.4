Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F64B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y84ZPTeD;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=UnJBJDC8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oJvAHbeeXex0zDLPUwcxlCXNJPy7OSWyXbodUNLPsXY=; b=Y84ZPTeDSgg/BX
	xh0j94vwUyK03CPdUxBJHOpQlJIb9p4kBd2NANTCYslkRg+MsI3LJBcHFEd2yh/vV9qxI11JLnZZq
	srDGy0AyPp2zSs2FACz98m598CHSYf4QzYA+upojIFGWClKMCrbMZRpCH/t+dxEIiNajt0mZJtZKX
	+/xqZDS2f9y+zcJx0oPy/eGzx6Rf0CxeayBLnzWc+e4UsoZdZiOO4M+c/htk3mxzWnj6vnx7/4Lxs
	PfQAjTZVPjeCQBrChEG8bhHl+mlnlhMwLMHDUIsRidJiBZOARshDVpph6yke78Q3Z/NCoa8/0Rxw9
	rm54LCb2DBA27i7DUy3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8DW-0000000GJhp-0O5r;
	Thu, 17 Dec 2026 09:56:06 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8BP-0000000GIOi-0vOS;
	Thu, 17 Dec 2026 09:53:56 +0000
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B85261716;
	Thu, 17 Dec 2026 10:51:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501063;
	bh=TpfzHVA4QljoNLLq9uKUa4cvfX8yDEaF0vmvNbhPcKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=UnJBJDC8t3tbihMzRW0d0GniAtTnomvG66oLdm6bSzRnek3tGog+ozyt5+3MnhpJl
	 pGmn/v/dNnPSjM68Wqq89B1Ge1IEipPJD1SH3aRzc8Wf1gElsoXCgViZtPaA9lGlxi
	 ZIfFiFm4OTRmLiY6p06sP4nHN/UhYX018l17YBMw=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:30 +0100
Subject: [PATCH v3 17/24] media: v4l2-subdev: Get state from context
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-multicontext-v3-17-29a163b875eb@ideasonboard.com>
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, 
 David Plowman <david.plowman@raspberrypi.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Michael Riesch <michael.riesch@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Antoine Bouyer <antoine.bouyer@nxp.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=TpfzHVA4QljoNLLq9uKUa4cvfX8yDEaF0vmvNbhPcKc=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EZ8ae45XCI3rg1pXXLbGpdE95TCYAN5BCyg
 pZXTGt8mDCJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGQAKCRByNAaPFqFW
 PJxZD/9Uxl4wKO+2pt1PwU3n3FBN6XDkTCGI2DvqcWoWJbpCbp/KQTy2ubUj48IMSIm2SxmPUNf
 TN3gSXFqLIK7R3jn64rzsghAj1mLDsLT2bfXv0hsZvMIjM7hgkusPuAbQARUfYQCatD+4c5DMXn
 YmT/PjnWJc0TbtZQaaiUlx8eSXrZQNRdvQckeiXQU5tpYulMsfjQBH1WMihJxw21sMkYnlbmTcf
 jf/sOFm97C28QJJdsMGfibURLjdlWpqhucLWKzEx0qR/OPwXtxEIQ+oAnqCwgFeklzvm+FZuvDa
 aXwk6sEgaLBUdYqurZ7o1GIKKCpvC8a8u3kysnFVCZnRnKIw/lCtoTawxCH0WsjNd2+bid1d/SS
 in3PSNQyYpUV1ieyS4Jt7Wr0grj5jsk5kwm2BvVHMB4EnDfYE5Zhyer1PdE9O+5Jw+gyPpikHWG
 VmU5UWlsLnx35g9dq7C+5XfMXsVClvS4kEK1KwRf/UbsQzI0c3Ev0k32hQ787YenUt5E7QIb7cB
 xEJMIh4UiRm05CaCjwl8sYHZl6mPCY+F9qR4+zt9l5rcCRBe7053bi1eHGoEFwV+duh1r/sFSna
 qTwGRw0uWxGtanOg93gM5QPoUuyTPIHzDtEirOgGkf4zBYB+IVW+okCSyBHXw2pVo9Gp2tl1zG0
 nlUXEoe7rdIfIwg==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_015355_453439_3D3EAB85 
X-CRM114-Status: GOOD (  12.87  )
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

The V4L2 subdev ioctl handler retrieves the correct subdev
state inspecting the 'which' field of the ioctl argument.

So far the subdev state either come from the file handle in case of
V4L2_SUBDEV_FORMAT_TRY or from the active state stored in the subdev
directly in case of V4L2_SUBDEV_FORMAT_ACTIVE.

With the introduction of multi-contexts support, there will be a subdev
state associated to each bound context. If we have a valid context,
use the state from there in case of V4L2_SUBDEV_FORMAT_ACTIVE, and
default to the subdev active state in case the context is not valid.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index 3f94928098de..decee0aeb6e6 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -783,9 +783,20 @@ subdev_ioctl_get_state(struct v4l2_subdev *sd, struct v4l2_subdev_fh *subdev_fh,
 		break;
 	}
 
-	return which == V4L2_SUBDEV_FORMAT_TRY ?
-			     subdev_fh->state :
-			     v4l2_subdev_get_unlocked_active_state(sd);
+	/*
+	 * If which is FORMAT_TRY return the state stored in the file handle.
+	 * If a context has been allocated because the subdev has been bound
+	 * then return the state stored in the context. Otherwise default to the
+	 * subdevice active state.
+	 */
+
+	if (which == V4L2_SUBDEV_FORMAT_TRY)
+		return subdev_fh->state;
+
+	if (subdev_fh->context)
+		return v4l2_subdev_get_unlocked_active_state(subdev_fh->context);
+
+	return v4l2_subdev_get_unlocked_active_state(sd);
 }
 
 static void v4l2_subdev_copy_routes(struct v4l2_subdev_routing *routing,

-- 
2.56.1


