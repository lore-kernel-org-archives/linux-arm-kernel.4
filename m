Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF50606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2MXDt7HP;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=qxajdkzt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nq3UUn2FbYwFZwS2t+/XDVanQJ6CtnTsa2zvpY0R11I=; b=2MXDt7HPqnVY94
	VhcNg8q6jtu0rLpuQ9L4Ag71YKuR8GFrdYGB5gwykegAT5fpB96qUaZrg3aszGSDucUH2025hSkvo
	IS7XFzaPcst8m0gQoIQVWewmjtP1xtrjJ+mYDeA+qc8uPub4aIr6eOeTmnyvSewmehyfIvjEdAqja
	ubnoNav/f64Uthvck/9p/3aJ+9EZWVBKrsHM4WECE8w86JM2XA/6vQeWjiyxcPOiRUY6GFreQ5LNt
	icpJ4RC100gVDpxcmXhNaDy4KuXEtcValkpsrCl5zgOUBycOvMfOMBhhwTMOsQsqM9V0ULTEsG/0c
	/eC8aaA8FchvzQzBDyMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgb-0000000HQuD-1L41;
	Thu, 17 Dec 2026 16:50:33 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEgR-0000000HQnw-2FUG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:50:24 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id A80B6DAB;
	Thu, 17 Dec 2026 17:47:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526051;
	bh=ci5x114IRi8QEiocpWsEhcARvEwPR5Rvg4w9Pr+Y81Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qxajdkzt1OB33sfNSj9R8H+izfdQPRNC13/QPwXNU62uNix+M7M10+BHDKwjplWQT
	 gevOJIu3+R5WLmTgpzk8qqaV6Fabjm0JL1jL8a3Wrw1vBE4F++Vf5u+bNkcJuvf2Ob
	 lAZAZbHS1vplRVSK5az1K+oMjoL1yF8zq9C6UcvE=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:51 +0200
Subject: [PATCH v7 03/10] drm/tidss: oldi: Skip the bridge lookup for a
 secondary OLDI TX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-beagley-ai-display-v7-3-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
In-Reply-To: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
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
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLFOZQP0JU3yBbje8Nff9EVDdFSfAH9HpABf
 HianiIEFiuJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxQAKCRD6PaqMvJYe
 9fUMD/9J5UIdyrEsR1wFVi1tSGupZAyYOsw6My/r+6n5BFzWtRnMoqNkIWgCppiCgpB9pE3g09b
 D8eYuZvUH52eQP5XsDMyT5avDdonzTTnnTQw6w+HDvb/bYJt6/QhDNUwpnw5x4PkqB4aSknIEt6
 7l3pk/NMvqMucMvJpSrrT3bf2GRKQh2U3iUMZ5Uxzqqy2vLs3429XdCob/YRCbtAJLdL3/qgNAx
 NJQdY03dGVrePuOZolmxs/nJ8cyBUbDceeNRQ5J/kM4Ngv4t0S4NN/+1rtjb+0+MF9ae+A9Cwqv
 666snjXSwcI2jkcKRUl+spgLXBAEHm0RPIIDsB4zt1PXkJlQpZWU48HIvBXnC/m/TT2a+Tq+9u2
 oVcIlEp6ctDOiywqlJRItbeBGQwe6E3iPZ5le7XZECYKyOlcB6A9VnyUkqfSEHHfZW05PAwJhlV
 X7eHu3mIPCfdtObfA8lqpngkOzpXRLs1NV+WD/wJ2dSBsc8WJ27LCePcg3cUCjHyzJ+yCJg1rop
 ri0ztOZxhBwLaBai9mEOdcx6lk765v84c94Mqo3PXce9inK+PsYKAmtzLilci0FS9Z4BosV7JIT
 Ivfv5yfNUYPi4loS9MZOHUfNiOiQeSTE+3RLogVjzkk0i1LRCKrtlU8fbdWlCvyTxCXn5r8V1HC
 0GC/EZHW99Cmbgw==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085023_753789_DD29CC77 
X-CRM114-Status: GOOD (  17.07  )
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


