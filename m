Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39DF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hcCRz2T7;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=zV6rijsA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eljgfnAwIuhK67ySWoAfjHKVw/ixo1hcDIAj6go86kg=; b=hcCRz2T7aflpSB
	M3Ayz/khfTmSCGwF4YKQpqGZMs3W04zMuzicu+3XdEHIf6kdm1pgbYIbVlm4apSN8Cev0zh3uF6sm
	B7ztbRQnOY8ZC5f/enMUIs4McGAYAh4lQ36ozAK8B+9sJ8tQNHe/mTLwQNa8Ce0zZdY9pVnLy2And
	qxjicG5shcig1Hjc+kaID2wa4SWM5hEnc017gyTTbnfA8Yj5LuaP5PGeILkYw0EHOEagnqJDxjiwV
	aZBXDs6JqYZwwvbK6nxPOK6hgZ4TNR0aIq71j51SfZwHqBHg4G9e86kziluV9cOgKpqlYunihZA5h
	mZ9fFRDh1Vbb9NQUuFWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqp5-00000002tzL-3Squ;
	Mon, 30 Nov 2026 02:08:55 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqp2-00000002tx9-0iE3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:08:53 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 7C4E74585C;
	Mon, 30 Nov 2026 13:08:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eljgfnAwIuhK67ySWoAfjHKVw/ixo1hcDIAj6go86kg=;
	b=zV6rijsAOFRpwNn4CD3cmoKMmOCSg55YYaBxMnZaJusVAy4VOMWdfAA4XTq+H6biQ90Spe
	8CoW9+Kd6Vgz6fB+pwXzKr3kZGv6NSHBcFSUoxVXn2y7Bo1DIdOi3N9TYmT4ojxr+TlNge
	K5yosS0mmiWmRtKEUk7NSGTXc8/aQOBfAivbr8npjPITKRLq9AIgQF9y97g8b/DGLhcBl3
	svjZVerZtlGewkFqZWy7wrNrepb9mmCBH2i86OdhiMDSCw0gbEKAokFwsqoBlXPjeBAjAl
	PDnp8k5/+0RFnDQaIbW7I8KBRYoIJ2xksewKEAppNppFDA242NCssuB+ty5Ptg==
X-GPT-Reason: legitimate; the message is a technical "RFC PATCH" regarding
	a Linux kernel driver (drm/bridge), which perfectly aligns with
	the personal/professional context of the alastair@d-silva.org
	mailbox; the sender domain (d-silva.org) matches the recipient
	domain exactly, indicating a direct and trusted correspondence;
	there are no marketing elements, urgency tactics, or external links,
	and the content is a standard software development contribution.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 06/13] drm/bridge: dw-hdmi: Export dw_hdmi_phy_enable_svsret()
Date: Mon, 30 Nov 2026 13:07:51 +1100
Message-ID: <20261130020758.3593663-7-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180852_414747_D3C755AC 
X-CRM114-Status: GOOD (  10.78  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export dw_hdmi_phy_enable_svsret() so platform glue drivers with custom
Synopsys Gen2 PHY setup sequences can release the PHY from low-power
retention mode before reset and I2C configuration.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 3 ++-
 include/drm/bridge/dw_hdmi.h              | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index d63cd7a9f243..5a5c72f6e68e 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -1446,12 +1446,13 @@ static void dw_hdmi_phy_enable_tmds(struct dw_hdmi *hdmi, u8 enable)
 			 HDMI_PHY_CONF0_ENTMDS_MASK);
 }
 
-static void dw_hdmi_phy_enable_svsret(struct dw_hdmi *hdmi, u8 enable)
+void dw_hdmi_phy_enable_svsret(struct dw_hdmi *hdmi, u8 enable)
 {
 	hdmi_mask_writeb(hdmi, enable, HDMI_PHY_CONF0,
 			 HDMI_PHY_CONF0_SVSRET_OFFSET,
 			 HDMI_PHY_CONF0_SVSRET_MASK);
 }
+EXPORT_SYMBOL_GPL(dw_hdmi_phy_enable_svsret);
 
 void dw_hdmi_phy_gen2_pddq(struct dw_hdmi *hdmi, u8 enable)
 {
diff --git a/include/drm/bridge/dw_hdmi.h b/include/drm/bridge/dw_hdmi.h
index 8500dd4f99d8..484a909b9fbd 100644
--- a/include/drm/bridge/dw_hdmi.h
+++ b/include/drm/bridge/dw_hdmi.h
@@ -213,6 +213,8 @@ void dw_hdmi_phy_gen2_pddq(struct dw_hdmi *hdmi, u8 enable);
 void dw_hdmi_phy_gen2_txpwron(struct dw_hdmi *hdmi, u8 enable);
 void dw_hdmi_phy_gen2_reset(struct dw_hdmi *hdmi);
 
+void dw_hdmi_phy_enable_svsret(struct dw_hdmi *hdmi, u8 enable);
+
 enum drm_connector_status dw_hdmi_phy_read_hpd(struct dw_hdmi *hdmi,
 					       void *data);
 void dw_hdmi_phy_update_hpd(struct dw_hdmi *hdmi, void *data,
-- 
2.53.0


