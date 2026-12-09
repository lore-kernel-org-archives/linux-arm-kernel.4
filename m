Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCF7606A687
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fb439gCF;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=f6j3D0/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nq3UUn2FbYwFZwS2t+/XDVanQJ6CtnTsa2zvpY0R11I=; b=Fb439gCFeDbzUL
	ATSktl/omTyQgAr5MLgWaQxWiEHG8FtgzdYghSz2Q3LA2SBOflfCQtGg4AH0n0rm7hNm26X9aS8Hy
	k0wswPcSYUGnIn27KC/TuF3JjMPK82nXVNsFOGauohqrNJOaUdUQSqmlEpel2I8FRV8b27O0LSq+I
	VQTarlEGyF18Hfg50FsF6/xhjGk+D8Ayxc/qG3wX+J/mtOoY1C/bqMvkJYW9WMhk024kGdSlAMp8G
	MFKS/Xh6eRmhurqSUJk2lsHKgwlRqUJenEMKUsLQuNK34bpZ5MWyettmRyMMUT8TFa0jQyXgzv8il
	/zG/fdEmSWqHo2PcFLUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1D-0000000CmDL-00gi;
	Wed, 09 Dec 2026 16:59:51 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1A-0000000CmBl-07I3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:59:49 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id AFACF5B2;
	Wed,  9 Dec 2026 17:48:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834895;
	bh=ci5x114IRi8QEiocpWsEhcARvEwPR5Rvg4w9Pr+Y81Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=f6j3D0/p4uUNGFyB6VDoUA0sK4kSQCFURVGXOPZqSXjyC2Xv8CBj/8mGY55aA36EW
	 PHk85x7TwO8ysVSbOEy8dphrQei4GZxElS1bGu9mgSi8rqt93y8ARItWLLvk4fHwBu
	 XVB0UYZVcsalQ80H5O4mJmHUGiyPwVqJYRuW6Rqw=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:25 +0200
Subject: [PATCH v6 02/12] drm/tidss: oldi: Skip the bridge lookup for a
 secondary OLDI TX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-2-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2632;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=ci5x114IRi8QEiocpWsEhcARvEwPR5Rvg4w9Pr+Y81Y=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbr7iJJVMTiOKrHrEI4a1lUgicsbXezNqBQr
 5napj5+Y3SJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG6wAKCRD6PaqMvJYe
 9c74D/0bFR5JIK2d/RHQnrJp9Z+8/J98tAIX2Lx+/+fZXhmzrscJFcYOYnf8lVuTkIMT3+aKg5t
 Gg7vlUOMkargYYX8leGmJMMUXH7BS9LQYDuSC6ccWVBVNVosmq+4Sb4RQvxbWpFedS3rbuZS6la
 Tt8rCjOr+e9DvO2ajBVUJhGL1Al/q0tOR4GN2W+1fTniaPu4vXwyQPmVniAeuM5IIClCDIg3SMn
 3miEDuKY7sgfbJsmA9f8Z0Y2J86YphjC4aia5I07Uqxm8z+1xxHtKPyBjPFkK/Fg/trPoYCkjx2
 viO9cb7nXI9sUT0yTELrgPuG5Yx7puxQISyd7xhGTR2ljusnhc9wlDyQYlibF1D2ZSWLKqGcN6f
 9Qea8ugYFMwvOB05nPZZZ7QXmTShY2IxlCHr+mhLFerx8z1DW1TlXSrUiPB4gqmQVts3q9RQZ8y
 ED2fPsbiOVHieDJdvavmEq6SkP4x9PbFg4kAs4CbBtSVMGtuptZCnEmKsjlXYiqFVYoiYxkkKjV
 5RXaX3sMuWl/099rj8njwpxY+Sd1iY3DZIVoFm6ZH0Q+0ZsEqiKOkmnuyPnlC6G3W2daJMzk8Sj
 76tvkrsSAjkDgR+21WcAB3KBO3DIv47vEXpiLyUbmKit5seuqJXExXE7pwro73+9O96uN6v/imn
 uUw9aOVaSzPZi6w==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085948_269276_BF8A633B 
X-CRM114-Status: GOOD (  17.59  )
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

tidss_oldi_init_one() looks up the next bridge at the beginning of the
function. It does that also for the secondary OLDI TX, which is not
necessary as the result is just discarded.

Move the bridge lookup to happen after checking out the oldi mode, so
that the look up is only done for the primary OLDI TX.

This also makes the upcoming change to of_drm_get_bridge_by_endpoint()
a bit cleaner.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 42 +++++++++++++++++++-------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index f767b0c115ac..bcadf9d124fc 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -507,27 +507,6 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	if (ret)
 		return ret;
 
-	/*
-	 * Now that it's confirmed that OLDI is connected with DSS,
-	 * let's continue getting the OLDI sinks ahead and other OLDI
-	 * properties.
-	 */
-	bridge = devm_drm_of_get_bridge(tidss->dev, oldi_tx,
-					OLDI_OUTPUT_PORT, 0);
-	if (IS_ERR(bridge)) {
-		/*
-		 * Either there was no OLDI sink in the devicetree, or
-		 * the OLDI sink has not been added yet. In any case,
-		 * return.
-		 * We don't want to have an OLDI node connected to DSS
-		 * but not to any sink.
-		 */
-		ret = dev_err_probe(tidss->dev, PTR_ERR(bridge),
-				    "no panel/bridge for OLDI%u.\n",
-				    oldi_instance);
-		return ret;
-	}
-
 	link_type = get_oldi_mode(oldi_tx, &companion_instance);
 	if (link_type == OLDI_MODE_UNSUPPORTED) {
 		ret = dev_err_probe(tidss->dev, -EINVAL,
@@ -567,6 +546,27 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 		return 0;
 	}
 
+	/*
+	 * Now that it's confirmed that OLDI is connected with DSS,
+	 * let's continue getting the OLDI sinks ahead and other OLDI
+	 * properties.
+	 */
+	bridge = devm_drm_of_get_bridge(tidss->dev, oldi_tx,
+					OLDI_OUTPUT_PORT, 0);
+	if (IS_ERR(bridge)) {
+		/*
+		 * Either there was no OLDI sink in the devicetree, or
+		 * the OLDI sink has not been added yet. In any case,
+		 * return.
+		 * We don't want to have an OLDI node connected to DSS
+		 * but not to any sink.
+		 */
+		ret = dev_err_probe(tidss->dev, PTR_ERR(bridge),
+				    "no panel/bridge for OLDI%u.\n",
+				    oldi_instance);
+		return ret;
+	}
+
 	oldi = devm_drm_bridge_alloc(tidss->dev, struct tidss_oldi, bridge,
 				     &tidss_oldi_bridge_funcs);
 	if (IS_ERR(oldi)) {

-- 
2.53.0


