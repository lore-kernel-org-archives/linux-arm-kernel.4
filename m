Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC953606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YxYtUXeh;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=C5M7FHll
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X5KhJ7xZIDAuzGKD8oY/uXmmdD3IOIhbYxpUN/Jbhpg=; b=YxYtUXehhbNOU6
	uS0uSVOODzsTuQD0FjreaShGgerN+/iqiKdncO4wicZ4pkaRMYWfScZfVE4ZkPj6mXHjusc4LYQ2x
	FD4HztZKH/vovzT5uDQuzO4S9zabYBRgpsfp5RCIvdF8bqHbsKSJKzgAI7dAIRuAMjUX/hlVw/0b8
	x03/GN30NRth1owFMQJHu5hJHkkTigG5/OPakf4CmHkjLQEXEB7JPAaGQu3pUQfOgvPh0MmuregeQ
	rJKsc1L0mdoUvY+bypqITYAvuq8klbck8+2kc9zAlaMQxCuC8t42fzY4H6rN6BOxbKGp6DnOFvj86
	gSeAIUgpy4jkEG354rbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKt0-0000000CjiQ-2XhN;
	Wed, 09 Dec 2026 16:51:22 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKsm-0000000CjWD-0I0e
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:51:16 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 79A8E1D15;
	Wed,  9 Dec 2026 17:48:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834902;
	bh=tfFgHwB1ISfGFs0+EIKYyKHShe+27yaNauIGBnt0W78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=C5M7FHllYns9BGxNSm810ow2lhCHVdoiLkW6hIUqh7zGNeqrNYSYYof9+74Lx1dMd
	 sa2LvemRUbGenHFG0ZFO9Kbf8iDuBx70uL6EgV5rWWDZ171rHhkO6Y0omtPa69bfy9
	 2pDKLPj3QpEsPJktZG68Xa44lVuXzfGyU6Vwn8uw=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:30 +0200
Subject: [PATCH v6 07/12] drm/tidss: oldi: Skip the unconnected OLDI TXes
 before the init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-7-191e4892223a@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2768;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=tfFgHwB1ISfGFs0+EIKYyKHShe+27yaNauIGBnt0W78=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbtevhH/aloB2ev3eNDl9ynIHDvp6GD8HQS+
 KRV/p8r8UuJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7QAKCRD6PaqMvJYe
 9aVGD/9L4uZIbqtsTX8XLry1zPm33dnL6YEdT1TKfhJgXmd/9cw1cZjkMt1epZvg7k/itGTBkVK
 dkXp4hTQJwOe1tmIfIkVBI37mo4jbz2RrZKOAUCvk+Fmc+y7PSnhqDX9M3bYT6fjoIBCL54Dlkz
 riTKD5jNU3wAxy54Q6vp+8YLntS2L2pVu75KDY1vRmF4J1ugWVGAYNM26A4xkqJG1D54G9Zg4v2
 41TK9YrX8BX14nHqo/kj0UkfveSfdsBpcN8gk4FelowuLBf1CfgDw7YiQMRH8nNydHpyPIrxgjJ
 nXfDpb1DufFKMTx2390mttotNF6I0LvtgUwVUiKUUl/Ttgyl40ZhqBAhvIr+ZnUhHtJI8uAhft4
 Rkl/Dkr1EMn7PpWZ1zruA18H0zeihY5SRg5rGF8hj0dfng+xttlMWrz/AbzTuf1KzQTvGHYxp+J
 uUi1F+gadfKmUOBJ7xCQnmvY2xBEnNaIkE+eOyWf0I4OJKZF4to0d4EtAQ2PV2+aMPuYv7C/b5Z
 AHwIs0or/EQDlUCyCyFGRWv3iWZBDb3tOaO9hoEg2s5cI5rvm+1nAdGCgIeDhJmgwCvF9OHQmjJ
 cgIee3b7ujEOlwuBBt1NdglhcdiI7VXPeOwbAvIOMMJqTthHpVtMLxiP8RWPL8Z6uHJ0Z5/ODAo
 YK02Q+oQWiC2bVQ==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085108_282621_6ADB33A1 
X-CRM114-Status: GOOD (  17.57  )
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

tidss_oldi_init() walks the child nodes of the oldi-transmitters node
and calls tidss_oldi_init_one() for each of them. tidss_oldi_init_one()
checks if the node connects to the DSS, and skips the node if it does
not.

The OLDI TXes will get devices of their own. The DSS then needs to know
which OLDI TX nodes connect to it before any OLDI TX is set up.

Move the check to tidss_oldi_init(), and call tidss_oldi_init_one() only
for the OLDI TX nodes that connect to the DSS. Allow a NULL parent_vp in
get_parent_dss_vp(), for the callers that only check the connection.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index 57e414961a00..a8a29870212c 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -431,6 +431,9 @@ static int get_oldi_mode(struct device_node *oldi_tx, int *companion_instance)
 
 static int get_parent_dss_vp(struct device_node *oldi_tx, u32 *parent_vp)
 {
+	u32 vp;
+	int ret;
+
 	struct device_node *ep __free(device_node) =
 		of_graph_get_endpoint_by_regs(oldi_tx, OLDI_INPUT_PORT, -1);
 	if (!ep)
@@ -441,7 +444,14 @@ static int get_parent_dss_vp(struct device_node *oldi_tx, u32 *parent_vp)
 	if (!dss_port)
 		return -ENODEV;
 
-	return of_property_read_u32(dss_port, "reg", parent_vp);
+	ret = of_property_read_u32(dss_port, "reg", &vp);
+	if (ret)
+		return ret;
+
+	if (parent_vp)
+		*parent_vp = vp;
+
+	return 0;
 }
 
 void tidss_oldi_deinit(struct tidss_device *tidss)
@@ -467,19 +477,8 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	int ret;
 
 	ret = get_parent_dss_vp(oldi_tx, &parent_vp);
-	if (ret) {
-		if (ret == -ENODEV) {
-			/*
-			 * ENODEV means that this particular OLDI node
-			 * is not connected with the DSS, which is not
-			 * a harmful case. There could be another OLDI
-			 * which may still be connected.
-			 * Continue to search for that.
-			 */
-			return 0;
-		}
+	if (ret)
 		return ret;
-	}
 
 	ret = of_property_read_u32(oldi_tx, "reg", &oldi_instance);
 	if (ret)
@@ -611,7 +610,13 @@ int tidss_oldi_init(struct tidss_device *tidss)
 		return 0;
 
 	for_each_available_child_of_node_scoped(oldi_parent, child) {
-		ret = tidss_oldi_init_one(tidss, child);
+		/* Skip the OLDI TXes that do not connect to the DSS */
+		ret = get_parent_dss_vp(child, NULL);
+		if (ret == -ENODEV)
+			continue;
+
+		if (!ret)
+			ret = tidss_oldi_init_one(tidss, child);
 		if (ret) {
 			tidss_oldi_deinit(tidss);
 			return ret;

-- 
2.53.0


