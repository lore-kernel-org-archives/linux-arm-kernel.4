Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D64606A326
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 21:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IRQ9yjkJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/5xGmN0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FfFGU0loUz8YWq7tgaZPU39GV33buKZlDMfkBnyYHM0=; b=IRQ9yjkJ6UPz5yMfYh5kFtZT4X
	MtEm0oK3YYzrNSn5yUfT8yAp51Wv2ol1zAgsAuvXMQsz9ClhCssFDviggDOJ7xN32BsdDR/q5lcMV
	61j3ICkm+QvrVc/Jqos/g45uDGCKwFyJv2PKqih7AD0fNEwYYIOSwWMcxkI4x7JX2F5jgr8cLhmii
	pY+qle1MYhNQ220HjSJgfY3VOW+nwNRI44hyL9mDu82weNmiKbGB58x/oY4YCF0WaTMAciaTaRo0d
	tkUKxCnOuSHH/emTgfZV5cCLpSkwS3FF9qCU6ET4DhUnfczD7fsGvXIDLyINu81d/EDdo0xWvJUK6
	ao7BbsHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpx6-0000000FiAX-0wUs;
	Thu, 24 Dec 2026 21:02:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpx5-0000000FiAO-0Qwy;
	Thu, 24 Dec 2026 21:02:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F8536017D;
	Thu, 24 Dec 2026 21:02:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798146137;
	b=ILQEhivpSaWQ2ZA2l4bl/VRWqATksueRQT7L53sC0ko11Xn/k5+OXVlTumZyB4rRTjgB
	 R74Sh71ZNIg6G88Gikfarh0IzxSzbabQg4g3ecBV3F/Up4c4vz51fXm4R9faiPccHyaOQ
	 D3d2gwHrtPSp3bhN3IRfz5iI7RqRAS2fmyeB3HM10El0Zdqjt/vuI4c+KYZRpjTsJyx2z
	 LplUf828afSb37LTiPXZbP7I02DQyqWfnvg+bCA7KWA5VdmfpFJP6uno/Ji/Js6M+CQZB
	 w1ySoTT2KQ4Piy3UBmxAgjacKJtD4yZyXNCCBZDeUSfSodqNrjgNk00b/JBCoX8xOWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798146137;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FfFGU0loUz8YWq7tgaZPU39GV33buKZlDMfkBnyYHM0=;
	b=OOsz0GAFklme10XgboGFnn7SuoXaNixPDTcp4SGmnA9Qs43Vf1AEBEsYoa1T6OH9VuW/
	 b5R412Pnw8aNnBJjna/yspblEsQUfOnXYDF4kYbxETK2bnWL/BtufN7TkUCgLHvEw/qtE
	 Qt3Q8/ug5G2sY5dwyIVlmsCAnu5ZvPUtMbd53o2+OXITZar/llUOMsB67VufkpbqJN4qw
	 x/s2mN1jh0KRl/Mcszc7X9Fa4OAxM5oXN/AVh/d8UxHVDhfTtmuskT25UbV/CUwvthDnE
	 zW/DUlzpQLzq6hkV0mULJ9k2kh9xcpe5uj771ZEmKuwqpfbI2cNdSvZFYjsEIhCFSrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26AC71F000D9;
	Thu, 24 Dec 2026 21:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146137;
	bh=FfFGU0loUz8YWq7tgaZPU39GV33buKZlDMfkBnyYHM0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=O/5xGmN0w1yiPp8VavLdjDLQR1m+e8YnbHjw+3qgv1v/jcyESILmA1DtUsazoSNYl
	 aD0M7EVrdF7Iw/ihCAMC9F+ag34JUKtH+v9dNbIoyYiicYxQHgYyF+EOg3UOJEsweI
	 7Tcf5R0eD7s0QN4+Vpgcy5V7ClAWZw0Wfrs+GHviK3Rj+ADVeLPLNLCvHhq/SVoTqH
	 WAyjtaBYL/Dxdj/4yK4PS+HL8izrxKjXXFzlearp2qFc6MghqZCoNObbx9hAFhxrJq
	 7YFtjyDT//VqWj6Vaabhh588EenAlznPVSynFjYQ7QgBgAkf/zAprjnf1pVUzfiBPV
	 Egxt+NQWERf/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70A7D576AE;
	Thu, 24 Dec 2026 21:02:16 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 05:02:15 +0800
Subject: [PATCH] regulator: of: Use node parameter in of_get_regulator()
 fallback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQ7CMAwEv1L5jKXUKT3wFcQhSd02CBJkpwip6
 t9J4DirndlBWSIrXLodhN9RY04V+lMHYXVpYYxTZSBDY090Rj+g8LI9XMmCecaFC6Y8MY5k2Zr
 BULAOqv4SnuPnl77e/qybv3Mordce3imjF5fC2qan08ICx/EFMNO3d5UAAAA=
X-Change-ID: 20261225-b4-regulator-of-get-node-623e30402c3a
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 stable@vger.kernel.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798146135; l=5206;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=K8jjLAH954LGJfBJVJu3FRHwPzz3cGB9jN0rKicVkqM=;
 b=pc5xC7BNJ8ZklBdDeorKmFo9k64OyxQNTQlj/G7RBn3n2kTG+iRrPEqHXfnnHwKELutChEJQc
 t/Xmw/Twn6LDlkgC/uJlla86ZOkQ4CVE4i9zF+D8wTQP3FWBsvkLwlO
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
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
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Commit 5441b6975adc ("regulator: Add of_regulator_get_optional() for
pure DT regulator lookup") added a separate device_node parameter to
of_get_regulator() and updated the initial dev_dbg() and
of_parse_phandle() calls to use @node instead of dev->of_node, but
missed the fallback of_get_child_regulator() call and the failure
dev_dbg() message.

When callers such as devm_of_regulator_get() or
of_regulator_get_optional() pass a child device_node that does not have
the requested "<supply>-supply" property, of_get_child_regulator()
walks all children of dev->of_node instead of @node and silently
returns the first sibling's supply. For example, on RK3588
rockchip-pm-domain, power-domain@13 (pd_vcodec) omits domain-supply
and instead of falling back to the dummy regulator, silently binds to
a sibling domain's supply (vdd_gpu_s0 on power-domain@12, or
vdd_npu_s0 on power-domain@8 when enabled), causing VPU decode to
toggle the GPU or NPU buck regulator.

Passing dev == NULL, which is permitted since @dev is only used for
dev_printk() messages, also triggers a NULL pointer dereference on
dev->of_node if the direct property lookup misses.

Use @node in both of_get_child_regulator() and the failure dev_dbg()
message.

Fixes: 5441b6975adc ("regulator: Add of_regulator_get_optional() for pure DT regulator lookup")
Cc: stable@vger.kernel.org
Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Testing (Cool Pi CM5 GenBook RK3588, 7.3.10-edge + this patch, with
of_regulator.dyndbg=+p):
- Static / compile:
  * make ARCH=arm64 W=1 drivers/regulator/of_regulator.o: 0 warnings.
  * scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
- RED (unpatched 7.3.10-edge, stock DTB):
  * vdd_gpu_s0 open_count=3 (mali + pd_gpu + hijacking pd_vcodec);
    regulator-dummy has no power-controller-domain consumer.
  * H.264/H.265/VP9 hardware decode (rkvdec0 -> pd_vcodec) increments
    vdd_gpu_s0 num_users 1 -> 2 -> 1.
- RED (unpatched 7.3.10-edge, DTB with &pd_npu domain-supply and
  vdd_npu_s0 minus regulator-always-on, rocket unloaded so vdd_npu_s0
  is disabled/users=0):
  * pd_vcodec migrates to vdd_npu_s0 (open_count=2 with rocket
    unloaded, 3 with rocket loaded); every H.264/H.265/VP9 decode
    toggles vdd_npu_s0 disabled(0) -> enabled(1) -> disabled(0).
- GREEN (patched 7.3.10-edge-regfix, stock DTB):
  * dmesg captures:
      rockchip-pm-domain fd8d8000.power-management:power-controller:
        Looking up domain-supply property in node
        /power-management@fd8d8000/power-controller/power-domain@13
        failed
      rockchip-pm-domain fd8d8000.power-management:power-controller:
        supply domain not found, using dummy regulator
  * vdd_gpu_s0 open_count drops 3 -> 2; regulator-dummy gains
    power-controller-domain (open_count 7 -> 8).
  * 6-codec VPU hardware decode (H.264/H.265/VP9/AV1/VP8/MPEG-2,
    60/60 bit-exact frames each, 0 dmesg errors): vdd_gpu_s0 stays
    enabled(675000uV,users=1) strictly throughout while regulator-dummy
    transitions 8 -> 9 -> 8 on H.264/H.265/VP9.
- GREEN (patched 7.3.10-edge-regfix, rebuilt DTB with &pd_npu enabled
  and vdd_npu_s0 minus regulator-always-on):
  * vdd_npu_s0 open_count drops 3 -> 2 (with rocket loaded) and 2 -> 1
    (with rocket unloaded, state=disabled, num_users=0).
  * Rocket 3-core runtime PM, 200-1000 MHz / 700-850 mV DVFS, DRM BO
    IOCTLs, and Mesa Teflon delegate load all pass.
  * With rocket unloaded (vdd_npu_s0=disabled, users=0), all 6 VPU
    decoders decode 60/60 bit-exact frames with 0 dmesg errors while
    vdd_npu_s0 remains disabled(700000uV,users=0) and vdd_gpu_s0
    remains enabled(675000uV,users=1) before, during, and after every
    decode (regulator-dummy transitions 8 -> 9 -> 8 on H.264/H.265/VP9).
  * modprobe rocket cleanly restores all 3 cores and /dev/accel/accel0.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Root-cause discovery during RK3588 hardware testing, patch authoring,
  and live hardware-in-the-loop verification: Antigravity CLI (Gemini
  Neon).
- Independent adversarial caller, code, and raw HIL log audit:
  Antigravity CLI (Gemini Carbon, High).
---
 drivers/regulator/of_regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/of_regulator.c b/drivers/regulator/of_regulator.c
index 81d4f8b64..f009c9bdd 100644
--- a/drivers/regulator/of_regulator.c
+++ b/drivers/regulator/of_regulator.c
@@ -625,11 +625,11 @@ static struct device_node *of_get_regulator(struct device *dev, struct device_no
 	if (regnode)
 		return regnode;
 
-	regnode = of_get_child_regulator(dev->of_node, prop_name);
+	regnode = of_get_child_regulator(node, prop_name);
 	if (regnode)
 		return regnode;
 
-	dev_dbg(dev, "Looking up %s property in node %pOF failed\n", prop_name, dev->of_node);
+	dev_dbg(dev, "Looking up %s property in node %pOF failed\n", prop_name, node);
 	return NULL;
 }
 

---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-regulator-of-get-node-623e30402c3a

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>



