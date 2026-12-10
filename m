Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE765606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9t2x4Vj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erotmNY5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d+HLGtFDGxzO1Oqx3+2XcTxos3yjDOC206d/3IazLu8=; b=f9t2x4VjE/NOXm/cvM5w3FL9I4
	Nir2N7hJBxtEozlw+bfTjg9F9p0KTJdAKAcFOvZlnRoXj94V35GXMw7KFPNq4yzbqmIArL5BQrq+w
	n36h7qvZ5NpoylAGA0O9lMC5mp4tR1oW7lQw0b9iEn0QoFBFpPxUVlHfnSQ9SBDs0mr7P1lrEv4R8
	4FpNHj9heIloW3OjVWQLZl1FRtZuzZzr2S2vUA+5Pzb69Zlg2AqfrpEHbXaLuQQ2FPQ1omXQgZQGx
	qm41u6VKf/g8etINnAA3fnClx7kbJNDmOFjQ7SYcW0t6E+md5kVMdI+Soc3niL4OyIUMVpMYnlFKr
	kO0MMKaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblEl-0000000GcIe-1hRH;
	Thu, 10 Dec 2026 20:59:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblEk-0000000GcIC-194c;
	Thu, 10 Dec 2026 20:59:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CF0740754;
	Thu, 10 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936373;
	b=JC/k6euBDhzk1jj2fRkePzy+PkZjOuGHyQsTFpofIxRP3DRjqSnCjG7W+s2AFtUuTSz9
	 xnY8XUg+hQf6GXc7etLb00MxX3d9mVODcaWfYvp7utQ1NQVwUMACX/e0wW9KNwP85qeL0
	 sA//vrMECVkMUZQz6mrlMjZNVJ/2lroTMrd04nQUETHYYTY4Jc0TQHFaBwcG92kVqWtwl
	 FaEyZxEleeIQcLiN+L+xa6umjPn4B5hWQsSckT+oDUfVRxmMhz5jpPAAornsBxRiAwTl8
	 n62RaqENrmM5S3cqmZne+HDro2L6Oke+BUxt5vJR3FrrTsNBmhzP7k4tw9L3aWYXrtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936373;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=d+HLGtFDGxzO1Oqx3+2XcTxos3yjDOC206d/3IazLu8=;
	b=tpQQo8bciCBQrCMmBC/AE+YfvJNqgjBwp7MhVJVHjRLhcqwK4A8s/W8Y8K1xJOi+ZsPP
	 di0L5O+nqCYcOthd1uYL2KjEPHJOCEXbxqPuVUqAP5GktEEdO9L8rLrYaGGmY1+7YufxF
	 a3c6F84ysQQYqgI9rLMn6DAnGv0+rxI3yn4dXM287+cjNaFyFWPo/uqCFgGBunH0QpbEX
	 mMzhJASn294Z4o8rvPziUCTDYDCpUteECe9GmgiqHS5XQwM38swk1RuFjAI+MgMgKqoWQ
	 BGX4K0s692TwZgYrYlQQhT0xs+0F6rzG+ckp53RjOrxexaT/C915Z+2lRjwy/z4nKsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55D401F00A07;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936373;
	bh=d+HLGtFDGxzO1Oqx3+2XcTxos3yjDOC206d/3IazLu8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=erotmNY5vKdFXeipS2lCjacwxJk1wy3nBR3oo/34af7ZwKxeP65kkHJM7C76wIdKX
	 9nb7hFDtVi+Ah9eoLeGb+OGE4uHHbOfwZQ1xlOHT5eSuMblXjXL5+45LvCN7G6UEwp
	 VjwC8Yaz7eIyVExb1A6dBy6+nvxRGnrgfa8QdOyWHGMnRLmQ9HnvFNFChcXYbS/Tyi
	 aM3Xw7jUKrhOFYVrQXPrFRGZpIJgslnRecILa1cRPU+HOZYxD0yxfoxhx0naBD3lbK
	 XXLnftVDZL0VS5vaXby+0FPUqNAHwIy8Ci5YIX3j2MtnsWHQ0qivAbEFvvz9++HUQI
	 Q2mJN1w06ltFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D648E522E5;
	Thu, 10 Dec 2026 20:59:32 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] arm64: dts: rockchip: fix hdmi on
 rk3588-h96-max-v58
Date: Thu, 10 Dec 2026 21:59:11 +0100
Message-Id: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33N0W7CMAyF4VdBuV6QE5c15WrvgdDkJm7raaUs6
 QoT6rsvBU1Dk8blkezvv6jEUTip7eqiIk+SZDjkUTytlO/o0LKWkLeyYJ+NMRsdTroLveiPo66
 jhJZfaRzJd5rQVwVSQR5R5fdj5EbOV3q3v+30Wb+xHxdvuegkjUP8urYns9z9ZNz/mclo0IwlV
 BZqXzb40vYk72s/9GrJTPYXsmAeQDZDBOCRLYKr3F8I76HyAYQZAudCIFttAjf30DzP33sHD2h
 kAQAA
X-Change-ID: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796936372; l=2520;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=+71qUtbXhO96IA4YzqUZLdIQHXuzcZBzwXeHPZqxm38=;
 b=BKTxMw8yp++wC3LfaLFqehteakyFNipdvBpEPrHLD6Luc79A2oOF3zoczBZMhywhqoW0jryjO
 20tjjxgjIiNBNRGKPUE3vnMW2N8uRX/vKXHOEznQUp8uBQsTYLn3Pyn
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: joachim.eastwood@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series is an attempt to fix the broken HDMI out on the H96
MAX V58 board. On this board the on-chip DDC controller doesn't manage
to read the EDID with the default pinctrl settings on the scl pin. The
root cause of this is not known.

It was noted in the original submission of H96 MAX V58 [1] that HDMI was
untested but was assumed to be working. This is not the case.

Patch 1: Remove Schmitt trigger input on scl HDMI pins to make EDID read
         work.
Patch 2: Enable HDMI sound on the board.

Tested on both an old Samsung TV and a more recent LG.

Viktor Oreshkin: Could you please test the first patch on your side to
                 confirm removing smt on scl works for you as well?

Also note that there is no schematics for H96 MAX V58 so it's not
possible to see where they screwed up the design. No other board in
mainline require this type of workaround.

Based on linux-rockchip v7.5-armsoc/dts64 branch.

[1]: https://lore.kernel.org/all/20250108-rk3588-h96-max-v58-v2-0-522301b905d6@gmail.com/

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
Changes in v4:
- Use label override on scl pin (Heiko and Sashiko)
- Turns out that pull-up is not what makes the DDC bus work. Just
  removing Schmitt trigger input makes it possible to read the EDID.
  There is obviously something wrong with the signal integrity on the
  DDC bus on this board.
- Link to v3: https://patch.msgid.link/20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com

Changes in v3:
- Drop DRM patches since its possible to use dw-hdmi-qp internal i2c.
  Thanks to Viktor Oreshkin for figuring out this.
- Add patch to enable pull-ups on scl/sda.
- Link to v2: https://patch.msgid.link/20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com

Changes in v2:
- Select DRM_DISPLAY_CONNECTOR in Kconfig to prevent a possible eternal
  probe defer (Sashiko).
- Rebased on drm misc next
- Link to v1: https://patch.msgid.link/20261118-dw-hdmi-qp-bridge_attach-v1-0-e370920bc7f3@gmail.com

---
Joachim Eastwood (2):
      arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
      arm64: dts: rockchip: enable hdmi sound on rk3588-h96-max-v58

 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 13 +++++++++++++
 1 file changed, 13 insertions(+)
---
base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19
change-id: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33

Best regards,
--  
Joachim Eastwood <joachim.eastwood@gmail.com>



