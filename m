Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87504606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 06:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DCF0y7PP;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=RhB+BszO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G1rKgfit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=swVvURXuRhxIYryucrA3cRCbKLUD2WRCH3Dw1swEOHE=; b=DCF0y7PPdgMWzoUPh14iG4YHUq
	NVA8ZnGSpFt3Nv/EZqMTOUWYUl0Mujl0Yy8HlGjqy3PALJkbkVRDmfbbLT1l3/rEcyBfZsKud1ZW9
	uZdHdk9WTpjBP1XK9eII5vQUM14ApImrZLUN2h5cAPxSiqHnyny/H2OIA6Z+Y4WjAHA04649g+vjw
	Ee5CV+FEPO5vykKk2f2Z6K2/Oy91t6LUWFVJgsDOI6Fbr7Aob04BCfXzzEW98OTMEzHaAllO8j4h/
	N/v09FtmnidcNwIF2FZ1BvZD8JxbyqlpKgSm88Twsrt7jtmP6IkdCD56M/6rXPg3ZN3BTTVqieuvX
	paPP+JXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftZz-00000009ql9-080v;
	Tue, 22 Dec 2026 06:42:35 +0000
Received: from fout-b8-smtp.messagingengine.com ([202.12.124.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftZv-00000009qkT-31Py
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 06:42:33 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 8F5531D00159
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 01:42:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 01:42:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1797921748; x=1798008148; bh=swVvURXuRh
	xIYryucrA3cRCbKLUD2WRCH3Dw1swEOHE=; b=RhB+BszOjZTrsGVJfV8N8+SCHv
	BzRx8ss9dBlAVBinO3+Uhl4s61K9CUY78Rx+2icc2MwRjw+U/WHAu7FXyB2f7+pn
	N8YiZnzKG2yUwrRGR4TjQR9zORBldylScfwGU7DQzDI2nW/kb2O7P8Rrlpr5kOJy
	c8fD2oE9VbPYxIkjeXRPSrukNLBC+iW3cM7PQfzqP1oPej9iBjICuNlGw88xvw90
	SGCM/PQDkM4hcBlvsnv0aSZpQHGyxsP5MJDV8rzZln9C3+5s21Dy7QSW83Jyl+yJ
	mPw4FuH+IjlPdN9Ia9G/ZDvXjg5uE9n2cYVck7DQfQjBlktI2C/b/V6VjfTg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797921748; x=1798008148; bh=swVvURXuRhxIYryucrA3cRCbKLUD2WRCH3D
	w1swEOHE=; b=G1rKgfitG1pgOnPJyvUJkpqBGlO8CCdSfPShwUai+dTpF67bpNT
	WECxTIytL7pXN2LbRzR491D57oUzQ8Tn//uqiVAX2NpxGetJDXpgbWGpP1ZxpjK1
	P5s+uXzB4sTgOxRKPU80hXdY0h92dQUvEfcGI/Ivzy1bVx0kfwNl4YhQ/O7fgudv
	SPpCsFwdb8rFWRh/hLUPaBQWuM9jBpVkgsJ304IeAbSNgPoea6zQvQcwGxDLi0wL
	jByI/n9gVPjYYXcB541KFPMBpl/36f8YQMGh3e0oV1XeiVrkeShqYvm4eWb+J55W
	eALKHthzIK+8sStUQGgIOe0eabm1+6b9Now==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797921748; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:YrtmZlpJvlls06GHrd0PCtrVbbq0O0CSLVmcuXZ7ko9Lun2
	CzUg9ArGfQVO39JNBVi/ivl0GMQx+15SorI4NmRWszxnncYBgS4+eTcTh3/Pt3Wg
	s40u2u1uQr2wXWFu5EDL2VoS1NT5UXmZbElqRbHHAjv+y8OmqAFG9mEOQTEL/myH
	Li1HgMAUbL4wQt2lPsQC2zhWZNomCBOo3cF8JOLte9EodID2WlMe/N/6drga4qF0
	KvIu2CFU3b/KzCYFGnA3SLJfQyUMsY/Ee8jQJ6s7hpdDLWUyNdHjZO6B4pafS5jJ
	32HbFL+sRWnW0Se0U58bC9NWii6pNa1sSMXlRGA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:HaRGVwfPxD1LXUaOvlLVSKX6wL3GAJikT6tldqWlCk8=:OinzkNyaJjTZgc/SjRprGZzRwZ8STd5RhJzrYoAy1H8=;
X-ME-Sender: <xms:0xsqa2VHyW2PGIe2yexSZQOGGU1q4Mn0wx4GFyy8ncA6lQ6-KaL2ng>
    <xme:0xsqa-aOJbkjA7UXzChThIB7F3wS-NdvZDsrSRCT_pUGXrzDvWA6e3uk40sYdGq3d
    Ckjn3NdA2n_pCLbANEPfqXAF7Hs07GqyzRIhic6743o-9XoCFQbNwVQ>
X-ME-Received: <xmr:0xsqa1y1uYtQwYVz3Cejvf2yTKSsQwdfMzxuZ5a8LjV7iaJ3wpU3GeT8Va_GJqVvsyX3CCWiWC6XOzVsBsz08rgfQwIAJWPEOm2CCVhYsg>
X-ME-Proxy-Cause: dmFkZTFy25pPsOCw56xmkTA4yQ/mw5AdwsM0XkUrjAB1PVbDc9kUXKsVRJgHeUWDEe/WwR
    FAD0R6S/ZvcrZtPLg5McNWeLN808FY8vXaOQCzHe3a19sGCxDQQWdugvLux+IwtAyOq4FJ
    7BcHLe6gdQNX/eb11o5mQTQOsCb9FFPjxGooOO4I2suWmL/nYenBZxZJuPcqg+xa8kv9J3
    37aJWFpazQlpnlseC+WrT/ZiNZM/cTGZAba7NduB8GKmXNzauzLuzTtriCdoH+rNQ029DO
    svM2If9S5fUI87n01ziTb00mo/l9/zBeOLE6N34220rA6fnSJ8eWevB0HrMR4VVdaQ6mSG
    XbytOo2aDG1eBivadEZpbfX2SqFE56ZA7090uSIJjHXq4/jJywtPDaVV6eLkTm5E5ncp5W
    Y7nQ7Zdnmo/so4s2BSeQu+bzwlO6nx/v8UAA/eqmv9xCfXPeNTawe0TqjjQT+7VJyy6dIU
    3GEEBFwttb68/O33G0KJaEZyybE+oAbM947jhzq5w9239dGcF8+P5RrNIwbaiCmAKMteQj
    KC8h3WKK/uxXMzSF4vBfm2e/G/HiOXpyesa4aH+GfBp1TUP0mtb9WRYp284eEVjET769GR
    zFosqFOfo6CndVjPdaMR5RilZieVcRgQIgLOlymp1nwhNzu20qsOkMqlKjnQ
X-ME-Proxy: <xmx:0xsqa20dgYJEx9WfADg3PIXx6QHPdrUkmm5m4Sf7FcRmK86_uekbrg>
    <xmx:0xsqa-kLcH4ZvvWJvMZPaWXjxvJn4R-8DwJPKvReckr6n0gv01S6YA>
    <xmx:0xsqa985M7Q74H-Lb45Gv1Nkez-9tNhGPaTb_XfnqW87xVi7E3HBmA>
    <xmx:0xsqa8IL-0S7RA2fIfHlK9w9OY0PlbPEwJZebw14o8mTS3FplWRz8Q>
    <xmx:1BsqayaTGEG3mAzTjagZ4m2ngO_AmzmAHFxSG12kAwkirDmIToHuwwnn>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 01:42:24 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: ulfh@kernel.org,
	heiko@sntech.de
Cc: sebastian.reichel@collabora.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	zhangqing@rock-chips.com,
	linux-pm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] pmdomain: rockchip: do not restore QoS that was never saved
Date: Tue, 22 Dec 2026 19:42:01 +1300
Message-ID: <20261222064201.2832725-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_224232_058464_719B2CB9 
X-CRM114-Status: GOOD (  16.42  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rockchip_pmu_restore_qos() writes back what rockchip_pmu_save_qos() read
on the last power-off. A domain that was off when it was registered has
not been powered off by the driver yet, so on its first power-on the
restore writes the zeroed save array over the QoS reset values.

On RK3576 this is the GPU on every boot. Read back after the restore, its
QoS is all zeros; with this patch it keeps the values it powers up with,
priority 0x101, mode 3, bandwidth 0x80 and saturation 8.

Only restore after a save, with an is_qos_saved flag as in Rockchip's
own driver.

Fixes: 074c6a422d86 ("soc: rockchip: power-domain: support qos save and restore")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Reviewed-by: Finley Xiao <finley.xiao@rock-chips.com>
---
Changes in v2:
- Rename the flag to is_qos_saved, as in Rockchip's own driver (Finley).
- Rebased on next-20261218; add the Reviewed-by tags.

v1: https://lore.kernel.org/all/20261101055633.101309-1-gahing@gahingwoo.com/

 drivers/pmdomain/rockchip/pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 44ad85baba05..85d5a6fbafb6 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -99,6 +99,7 @@ struct rockchip_pm_domain {
 	int num_qos;
 	struct regmap **qos_regmap;
 	u32 *qos_save_regs[MAX_QOS_REGS_NUM];
+	bool is_qos_saved;
 	int num_clks;
 	struct clk_bulk_data *clks;
 	struct device_node *node;
@@ -482,6 +483,7 @@ static int rockchip_pmu_save_qos(struct rockchip_pm_domain *pd)
 			    QOS_EXTCONTROL,
 			    &pd->qos_save_regs[4][i]);
 	}
+	pd->is_qos_saved = true;
 	return 0;
 }
 
@@ -489,6 +491,14 @@ static int rockchip_pmu_restore_qos(struct rockchip_pm_domain *pd)
 {
 	int i;
 
+	/*
+	 * A domain that was off when it was registered has nothing saved yet,
+	 * and writing the zeroed array would replace the reset values the QoS
+	 * registers came up with.
+	 */
+	if (!pd->is_qos_saved)
+		return 0;
+
 	for (i = 0; i < pd->num_qos; i++) {
 		regmap_write(pd->qos_regmap[i],
 			     QOS_PRIORITY,

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0


