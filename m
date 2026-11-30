Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69D2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3yRPOe7c;
	dkim=pass (2048-bit key, unprotected) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=sxd6qu4rkiso4oclbuiwl7g3o642yive header.b=CW8YWHSI;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=hsBO25ef;
	dkim=neutral header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=dBPKYB8D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lsK5ORvX0V2zdGONUyZCr4KXtzl5dQ0ZTk6c7Gdtkpc=; b=3yRPOe7cthY40BcOerykghH1Lq
	TX93SmP69w0OcXkYrETxhq2z7DCe+E0Gky5UL+D+mk/9ZijTF247FRDzcPuuAeQ/y36MWKuQNk45y
	TondEPi5CnDy+EpoedNs1mvgmUGujqlHEh+DWOfH4G/HVlrlmWSdd8kTpAJTiuRlDd5QWP9bhDkGt
	gPOMW9nd1ZOXMyam+03P+qg4mQQvo1YGR7WKw7vSWGPpcdcnZEMlH222V8kbG4Gcql+TnZM1fxAFz
	3eVJXeTZFn2m2ap77czcLZLwFitpmiH5vStWNyENsjQKyzOMLfswWdeE4RHO7NC25TFOZdc91HqFw
	DW8b3H1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Sf-00000005VvY-1O7j;
	Mon, 30 Nov 2026 17:46:45 +0000
Received: from a7-10.smtp-out.eu-west-1.amazonses.com ([54.240.7.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5SW-00000005VnK-3z1g;
	Mon, 30 Nov 2026 17:46:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=sxd6qu4rkiso4oclbuiwl7g3o642yive; d=merkens.bayern; t=1796060794;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=docxgyKwbhdpVTDyc472kAIZDrW66VNSGt0EpRF2fNs=;
	b=CW8YWHSIE4tCGWBSXzCq1V/QwRX9gTqHsTu2frnxu0tp7Z1qLF+K8HN1AN61/pdl
	1zMV3v9TCqZGNpOY96dYrNy6EgTm352UG0wCXRIGllHhWpoOn99cdRB382ZuvyEMEMg
	M+7+JnuUmqV3O4GAL6tk9iOuWlnYM2vdPf/tMabfPyAffcStkZAI4YgYPTgqpy4uWST
	9AiwFD6B2HuJU6PYQ3r8Nl2KCZjfaaKAvvd/gCsTTyDGk+mxz2M28K17R89u10JEvEp
	Y5hqOQwIRjO9wpoeNL6NB/WBycr6uKwsz+DczqBGhAS27MuvoAL06g51nCJdzpi8qEM
	Xudh2yB3RQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796060794;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=docxgyKwbhdpVTDyc472kAIZDrW66VNSGt0EpRF2fNs=;
	b=hsBO25efigAKxze2aN67svIJMeKt4j0Pc3Y10ruLpC/MwmkY8j/AzY8XUPkCBRSr
	C13eDN0ylhxlThcx3/kJSI5Qb47x8or5Ozu6jfOmqozhKJ8wTlUirlg5RrBSiQXAOSa
	u0IEX4lTGgpVW8kN+p1YwR8PbJGmFGzsyditkm38=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=merkens.bayern;
	s=dkim; t=1796060776; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=lsK5ORvX0V2zdGONUyZCr4KXtzl5dQ0ZTk6c7Gdtkpc=;
	b=dBPKYB8DBJgsbeUPq5Y6NnYPMMvNmBsx/3+w0/dnF+UGif6cHTpWfQ/gO9pAvCmJzEhYZy
	MVp96WlwcX3v9IsKW0VSBnBU8ay+LTv/KxJAFFuAoE+gcFJHHWFF26YeIz++jKxm5Nj6S/
	jL5YxKRpu46zRW/vIdqnipWQ9hU1V+5BTUo6N8WWp6/y/KiPjlkCZP0o5/OYGTahb8dgis
	Y50qYIqXj4KpMg+hAypPR7EYoGcUj281kR7IyClfsaxBb8uVD378RV+1CtWoGp78TZXUuB
	gt1HhSk+4pgGN0XWQgZgvDfo4nmMpH7BluPdHge66nbppymtBEuhCt0BOfacMA==
From: Tobias Merkens <tobias@merkens.bayern>
To: Heiko Stuebner <heiko@sntech.de>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org, 
	Tobias Merkens <tobias@merkens.bayern>
Subject: [PATCH 0/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S
Date: Mon, 30 Nov 2026 17:46:34 +0000
Message-ID: <010201a22d90cdae-7d210d26-ef8c-4326-b6a3-c1b9db5e53b3-000000@eu-west-1.amazonses.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
Feedback-ID: ::1.eu-west-1.raSfLfvWg7+BIo8LfVzs8x0+/uPH57bm7LXSV8KYx0U=:AmazonSES
X-SES-Outgoing: 2026.11.30-54.240.7.10
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_094637_125903_910AF78D 
X-CRM114-Status: GOOD (  10.97  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a NanoPi R2S with a UHS-I SD card, the board hangs after a reboot
until the power is removed. The patch sets power-off-delay-us from
commit 3c6f98b6e64e to 10 ms. The patch description has the symptoms
and the likely cause.

Testing
-------

Board: NanoPi R2S with a 32 GB SanDisk UHS-I card (SD32G), SDR104 at
1.80 V. Kernel: Linux 6.12.113 from OpenWrt with commit 3c6f98b6e64e
backported. I changed the delay at run time through a temporary debugfs
file and set it before every reboot.

  setting     result
  1000 us     hangs (2 of 2 reboots), default of the core
  1400 us     hangs (1 of 1)
  1500 us     3 of 3 reboots succeed
  2000 us     3 of 3 reboots succeed
  10000 us    1 of 1
  100000 us   3 of 3

The shortest setting that worked was 1500 us. The delay is applied with
fsleep(), which sleeps between the setting and twice the setting, so the
exact threshold is not known.

Not tested
----------

 - A mainline kernel.
 - Other SD cards and other R2S boards, because the threshold was
   measured on one card and one board.
 - R2S Plus, which includes rk3328-nanopi-r2s.dtsi and therefore has the delay
   as well.
 - R2C and R2C Plus, which share rk3328-nanopi-r2.dtsi with the R2S. I
   did not change that file.

Tool use
--------

I ran the tests on the board and chose the delay from the results. An AI
assistant (Claude, claude-sonnet-5-5) wrote the devicetree change, the
test images with the temporary debugfs patch, the commit message and this
cover letter. I reviewed all of it.

Tobias Merkens (1):
  arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S

 arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

-- 
2.50.1.windows.1


