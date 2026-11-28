Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDC0606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WvA6cMGo;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=fFte6rrR;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=HYLZbkrK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YB/NLva+kB2XP7F032KjraHivyxdhB6Ukp2VlIAnmAQ=; b=WvA6cMGoG56k8huYBxZHPs0b43
	35adl+Pi1eBtBuho4clcOKm5vvHf3+v5EGm9b3H9hlyl/iP6KmIK5ULdf3UMo+cpTP2vXNXpkAkuh
	wpFL7Nk4X3YG8neQK2gxzFo6yJKH51srdPZGGE2ylLPSpbNhuuh7CTmxHhG49YEEchmt5womhulym
	jcZ+T1avuQg+0PcSK49e25BvuxbYppIXdQEfXbU5H0bdr6K5BLTnzpnEyIfI9jgq0+154T+E5+Gzv
	hDLPscKNyxoAHiptttX6aYOGA1TjVkfmKqtkM812Nnehi+qjpF/rhXoZ+n6S5pZLEL1Kb3J1r2x1O
	KNoNXCaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjh-00000001Ghx-2vWS;
	Sat, 28 Nov 2026 22:17:37 +0000
Received: from smtp.forwardemail.net ([149.28.215.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQjX-00000001GdT-1tvD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:17:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be;
 t=1795904246; bh=YB/NLva+kB2XP7F032KjraHivyxdhB6Ukp2VlIAnmAQ=;
 b=fFte6rrRluzSf2AVpq/edTcs8X7yYarqKwS0plEzdFEm8xNWRq8KRJzBm878fdv3z1jKfXnN3
 +vFTHyeLtLkSEVWKuyAKZzfS2xp1EKOaci/1soEjeU6uJwAJJxhidXTJwo4BnxYxsATqLuau73O
 tAgB/SJG/pHgGZHtS/ASy59OpEg6oOgJgMXgLL+TEcQ3u6JNWctboqkJqW8/gS3DGBA6/FWzwPn
 GOJWD5xrB4SWkbBnMAiVT/fSka+r29ieqJaNTGd0xg3nh/W9H1XV9tLLvaDXObtp16wDqmpDQ5g
 NdsxsFpEgE7btyAZ21AXd0O4uYZbRSsMpntcmASNKKZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1795904246; bh=YB/NLva+kB2XP7F032KjraHivyxdhB6Ukp2VlIAnmAQ=;
 b=HYLZbkrK3IiP5p9SzUb0na/E0IuP6DgU7m3gk72u7o6Wf9P/mT4hzb8K7trD0Wj2uMhnqPASy
 xMBW3UCNnPinWFRHLGiiighgV4Xfxm6yO+9BrKkCjLdEci4FUKKVc4KFU/1GKplZUgg6HC3gy7K
 qi1odWNYV2tuWXZNGA51BbY=
CFBL-Feedback-ID: 6b0b52ed265b4cf8ece3f803:82b3d5948aac79d86fd3ad344785d81c
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52ed265b4cf8ece3f803
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 0/3] nvmem: rockchip-otp: Add support for RK3506
Date: Sat, 28 Nov 2026 22:17:09 +0000
Message-ID: <20261128221713.47445-1-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_141727_520378_E353102D 
X-CRM114-Status: UNSURE (   8.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the OTP controller in Rockchip RK3506 SoC.

The OTP controller is very similar to the one in RK3528, except that
trying to read data from byte offset 120-127 result in an ECC error:

  rockchip-otp ff4f0000.efuse: ecc check error during read setup

So, size have been limited to 120 bytes instead of RK3528's 128 bytes.

The final devicetree patch depends on the series "ARM: dts: rockchip:
Add Luckfox Lyra boards" [1] for a clean apply.

hexdump from an ArmSoM Forge1 RK3506J board:

  > hexdump -C /sys/devices/platform/soc/ff4f0000.efuse/rockchip-otp0/nvmem
  00000000  52 4b 35 06 32 00 ff 00  0a 01 4d 34 53 33 37 34  |RK5.2.....M4S374|
  00000010  00 00 00 00 00 00 00 04  0f 3a 00 00 00 00 03 04  |.........:......|
  00000020  00 02 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
  00000030  00 00 00 00 3d 00 00 00  00 00 00 00 00 00 00 00  |....=...........|
  00000040  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
  *
  00000070  00 00 00 00 00 00 00 00                           |........|
  00000078

[1] https://patch.msgid.link/20261125214421.1580359-1-jonas@kwiboo.se/

Jonas Karlman (3):
  dt-bindings: nvmem: rockchip,otp: Add compatible for RK3506
  nvmem: rockchip-otp: Add support for RK3506
  ARM: dts: rockchip: Enable OTP controller for RK3506

 .../bindings/nvmem/rockchip,otp.yaml          |  2 +
 arch/arm/boot/dts/rockchip/rk3506.dtsi        | 43 +++++++++++++++++++
 drivers/nvmem/rockchip-otp.c                  | 12 ++++++
 3 files changed, 57 insertions(+)
---
Based-on: <20261125214421.1580359-1-jonas@kwiboo.se>

-- 
2.56.1


