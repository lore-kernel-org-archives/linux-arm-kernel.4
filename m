Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2AF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xAU1rjJj;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=inA5kUZb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2AMPQfPk4HRO7XtgTzGXo/U0U/jnqfXSJ/Z5MABowgw=; b=xAU1rjJjES9sOW
	TijMyyoiXhu7UKyTMWpe8/C75jXVlCIrnLMVvhKiNwqfPgcyX5vxt09DgiwX4ns6s1gwZ22Lu8X3E
	GsaNkLle7t/4dnVMrTthz7Wg/Xn4TPsOxDr3NVMX173il6IdmED5VNS2ViRlFogq13qx4NFfPL+kz
	uSk5WLVOBkBobmWNKgcliaqwe7Ww9SWMskPnLN3Vt912uG7eFHO/zzwJ7T8z6X1pKVWvTgMIt+d5u
	By/TqiiLXE+JZjMA/lN6Mz8JbrJO8hzyocmti9mM0jO/ltXOk5sHqVyp4xgKictesp5vMI6QglBII
	uBnPTdYd8LeiGwQz88Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKt0-0000000CjjD-3uCX;
	Wed, 09 Dec 2026 16:51:22 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKsq-0000000CjYs-0mWa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:51:17 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8E2D12336;
	Wed,  9 Dec 2026 17:48:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834906;
	bh=JFMU/wykQboKxgYO3qKMgVkHtdNAOqwplTGph/IhWv8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=inA5kUZb2TYiEkJcZsMt2C1vQtH9IVu/0/MPbEKzaDz5r8m+ZiAXYGcy2pK66bDfu
	 z1VpQjNgQw+vNUAZwHKDo4aWGU7fkEhiUr+pb+L7DnbLiJLtC/VsYi/JzvfCb4ULCY
	 7joNcGZFtbgbMk8A1nLUe5CeXL20blEUhlEDQPys=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:33 +0200
Subject: [PATCH v6 10/12] drm/tidss: Add support for AM62P display
 subsystem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-10-191e4892223a@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1532;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=WlFYeQmed9Fc3Y6Mho6rt19BVPOikW9wlnUtwBYDGUc=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbu8SQSzbywmZ+elQxo/gs0EXdtTlxYxQSEZ
 yyips2kM8iJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7gAKCRD6PaqMvJYe
 9SttEACfWSXviHof2pramGQB6k7/XTB3WGB43BacE8MzHE694Fytcj5DtwNk3ACiKYt9XPMf/tB
 NWgvTzZW5xlb6ZVwFoanZLS6pSMqQ+nEBP/oqEzi4/lULm7biZ1s3DMGSOZA786TIQtW/YPcV+p
 1XLD2EqouATvAf/O2fEx/vgcZ6Sjrw6ZAyQTL0Dh7SnQ3aNzzrr2esmxxmj7nWUJDA0KubwsDHO
 NxIJaYVc3MmD1JeBFZ9AWUuB5YJaIJfzV0xqRp4wNd9831mpycq2ZNTTvvW8Qo9XzEORfHLOYmF
 +VzV/2HaFdUMA8nNmnuvUc8pWYYkJ1wwiyrPiHctkXkT3E/DcLbzSqV7AAzMs1QpArPEzPxrawD
 xYGkleoFi5jv6KU53YJRupioiJkehEmJZy4ni2pN0PrHOouZGwIZr/wY4fUtgzFXiQ9iIq+NF0S
 OK465dmO2GncpCYo3lY0wiPP2M1RZsGcpxACReREPJBTf/9ySsbWRRaHuB33ySgZDoBvUJkwXuA
 j7HPCfWC0w2K/H2nSzHXxFafY3g6S6yjAYp+tbv06JSG2AuIh94Oz8xqROc+nmOo2lKfRf9u7Ql
 hSEy6NG49n1A6q+YShJuKWdUsXNiSJZ2f313C77za2nLvbpW/gr8WLww4f9yW5Pwo3LlbK5jvRH
 6EIpDe6PSy2kRvw==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085112_520105_C29AE4BE 
X-CRM114-Status: GOOD (  11.74  )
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

From: Swamil Jain <s-jain1@ti.com>

The DSS controller on TI's AM62P SoC features two instances of the TI
DSS. Each DSS instance supports two video ports, similar to the DSS
controller found on the TI AM62X SoC. This allows three independent
video streams to be supported: OLDI, DPI, and DSI.

Since the DSS instances on AM62P are architecturally similar to those
on the AM62X DSS controller, the existing dispc_am625_feats
configuration can be reused for the AM62P DSS support.

This commit adds the necessary device tree compatibility entry for
"ti,am62p-dss" in the tidss driver, pointing to dispc_am625_feats,
thereby enabling DSS support on AM62P devices.

Signed-off-by: Swamil Jain <s-jain1@ti.com>
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/tidss_drv.c
index 01e9ed91e0f7..c94b89ea6818 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.c
+++ b/drivers/gpu/drm/tidss/tidss_drv.c
@@ -321,6 +321,7 @@ static const struct of_device_id tidss_of_table[] = {
 	{ .compatible = "ti,am625-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62a7-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62l-dss", .data = &dispc_am62l_feats, },
+	{ .compatible = "ti,am62p-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am65x-dss", .data = &dispc_am65x_feats, },
 	{ .compatible = "ti,j721e-dss", .data = &dispc_j721e_feats, },
 	{ }

-- 
2.53.0


