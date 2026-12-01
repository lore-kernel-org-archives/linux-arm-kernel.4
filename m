Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D05606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iltK6nM3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfBD1KYs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xEEqbBfmIqW4ldaCIgBAPDmx3HR1ExBibckMHa6ank0=; b=iltK6nM3x6O5YbKWA8HSxEvDdV
	+EymKpA98rFKA/4mm+YpLSPZ8rW9RiMSGB+ukcJAT2l7a5QknLLVBpBkIDZOp8aJrTEAVDWzRzkqB
	4MbxWO5bmPw76Ew3PPS6er2Zn7JZ641QGIU10rOBJrWsP+6TXD4kHAchbtlZTgCgmzVzaPC4YQaCW
	3gkNZosd8wFPM99KOYUVNT2xMSJeLPhe9qfT0MgSB5nhP9fRNXlbS2kzCn4OJxE5FvXA+y08HBxyX
	eFtahaWaPq2vmrsDS39ZK16Xe7g2oX1vIAli/0Th878BZzo8NMQdF+QC9sWXwbZ8c2eVJ0Wlb9d02
	RjFJTMBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUEn-00000009K7K-1nXt;
	Tue, 01 Dec 2026 20:14:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUEl-00000009K1f-0Vf6;
	Tue, 01 Dec 2026 20:14:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C78F744D87;
	Tue,  1 Dec 2026 20:14:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156042;
	b=k82zlZEc/2X215YCETM0ROdvlAclmjA/wSSAfsM2tip0Yetbe/dWZNZhMG20QOZOqHYm
	 /IApQRQtZEzApHea1eCrTLks3vHVRXd8h4yncHd69soEpAO8AnnXw0S5itff4RYe8053t
	 b1o+HQ/V5mFqHoS7Nch2O+atpwyXXQJhaxc4XT0L2Q7GsgZZizaj2P6fkuJqmyqRyvr4+
	 1qIIrdrP0aLXrNQsFRRmdJATR+WV1jorpKPTfsg9dDmDm1gOKktidn0PwKHTInDVMbu8U
	 uzlz9f/ROl6q5wgwiweEpXk9E/hmX90GPRfYZHImd3wBkpZLSLeQNOsLlazyqXUTuXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156042;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xEEqbBfmIqW4ldaCIgBAPDmx3HR1ExBibckMHa6ank0=;
	b=0y0EVKqexvP0xUaaSlVSma+rAirs5YCeFhcZODbLAjwk6bgblxClN4M27avW3vff0jQt
	 cLc0iYiu4SshRAzUzNBevmXkOhPbgYwP9t+qEieq3ims/ftBrijNdrApwPJHA29llxu/P
	 4ovC1DSiId7h4A7jD+flIpNWF+hREWvjiybUKI37cxZ/a4GRvCgmfj+fB8qrbfzXQJKPl
	 y/FTt0+R8RscqcIkMFYoj6lli3bJWkAWf8FrfqESr2bj3d7XQSS9sTDKUv90IWt8uwkLZ
	 GpU/IEj3c9cu2h+H2R4FFI0oIvQBVwSnKo0w93yndYd0xjlVLJGz6i5JIkgLRogUDeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4C141F00A20;
	Tue,  1 Dec 2026 20:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156042;
	bh=xEEqbBfmIqW4ldaCIgBAPDmx3HR1ExBibckMHa6ank0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BfBD1KYsvTjvQuF0PhgItKJmsmK8bZTsiOcSVN7hpqXnAbUX9EOKFBgQRCrfUlYWo
	 CXC4YXvkc2ZMEOiWMgSUSbU5fXJ7nE5Y//AXzzV3ZzXDusPd6KRkrILgX0rv4mRcBP
	 tIcDkbaRi2Nb4V8dJuyfrSexoFYBdb0aNHjbU71bnVFvE4YtrewnACifWQSFRtBhF9
	 DSU7mPZXgTQB4dVQpVjs9QRoSu+4g6bwudCXCNUFFexB0djBaVIIk1GnNjfCpgMvDB
	 ODSxLzAlcLCvO5bGwC+HQpsy7gU7ydpjjXDA7jgvAScb+T9QzCZwBW7739COiX2gNZ
	 ZGUNLAAARfLuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA10F4F093;
	Tue,  1 Dec 2026 20:13:42 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:12:59 +0100
Subject: [PATCH v6 11/13] arm64: dts: amlogic: meson-gx: Add #phy-cells to
 the HHI system controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-11-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=824;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=HHt1NF/LzM/HmVs16hm6fH6GMtuGEAmT5vswBxykTQ8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/Vjaj275NJ2uFuRYdFudIaXuYLJef79+zNbzF9EpL+
 kN+j10dpSwMYlwMsmKKLP1zLU+8u3z0zNc96ikwc1iZQIYwcHEKwES2P2T4ZxJx7uMCO+lWfuWH
 eRrXw07sO7I2bGVm34VrLW+yXjyYFsnwT+nIk0OvflfuOHteduvrCUVun+ccLvh6aXvs1QPNL4+
 5v2EDAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The meson-gx-hhi-sysctrl driver registers the controller as a PHY
provider, so add the "#phy-cells" property to the sysctrl node.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb..bdea3b914da1 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -589,6 +589,7 @@ hiubus: bus@c883c000 {
 			sysctrl: system-controller@0 {
 				compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
 				reg = <0 0 0 0x400>;
+				#phy-cells = <0>;
 
 				pwrc: power-controller {
 					compatible = "amlogic,meson-gxbb-pwrc";

-- 
2.56.1



