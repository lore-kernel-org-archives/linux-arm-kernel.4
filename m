Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74EB606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DSKI9J68;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se3di+K3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VUJ/fAr6VNMby11/vpzUa83loyeR1QjtR4arNWqG7FM=; b=DSKI9J68DPgh1Bl+QpqYtm2+Ai
	3xQfo6avDeJFqqH4EhUKEHZcijAbsPdhWa3kvFhewu3P+Hx8mXeMRZs+YyAFwQuJAsT2Kq+3ODanb
	KrYblPV/hDiS4LNqgwpyv65KTuANT84TeJoaw1b2yQorGo2td6W8vzywIVY58Mqe3OLOvCX6C4gBs
	EFSoNiyr8fxCZWuu3EzdfOYAHYT5B81/m2exlC2VMvwr1mRjybDj7NOOi6DheLsjZxPeHjhLmXCc0
	DVL8wq1P3sAGFf82FIq6xWCPd+2GtXlppgyqHXaIQwhOn01z7/ZQuY7pfSnOK04yHmVHJUNCYTtiV
	4tXtdXbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVMe-000000059iW-3bXD;
	Mon, 07 Dec 2026 09:50:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVMd-000000059hN-164v;
	Mon, 07 Dec 2026 09:50:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B40C860EF9;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637030;
	b=0umV5HOCfUBQKVCSOXEe0JkQgB4mS9cQG3ZesQt88P7xdDI+K+tXmJyCzTUDPOgdT7WH
	 CYhBjTvcOVFtwh15VRnFhtCDPBrTDZAiCKGjxMZqZX+sVgKCled6Aer4DvKeI67jhKY4J
	 pHhWnAhFtSAe5vN1gU670JkIEv70GwTYym03LAweUO73obKWqPEE10NXDCPlee3/0SYcK
	 tAg6LVZEFGfiNmrVG4XnA9qSYwbWn3mKwlhucJVQ5gJDqobp/O+cYty/UREjah1i0w4VY
	 U4hnnlyOrrumRB4v5aX/J7+LUvERUCd6w5mAc3KSDLp9TYCgcYgf/cduhGEj5Oo9IZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637030;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VUJ/fAr6VNMby11/vpzUa83loyeR1QjtR4arNWqG7FM=;
	b=V7XCuUKXsM1+1ayNur3VcF7XuhWAR1NurHvyPCz6jMlUPmZ4anaqJ8h5cqLfv2/UVJut
	 HiA3STzSkLDRLj8ZEXwnNsuTGK4IVqTRc+MuguQCiqmQ3vFpdle0aAN//ItqeFxkId1xi
	 UH58a8oDSXvMOZ6G1AZYDarKnhkCsTfZHhcfkHWDsW/hAwHeWlyJJr4Dy0r3ve79g8+Wt
	 f438vugKnkWHWl8DoZARAIcQLYYaQzY8KaGsloal26nvkHjr6Kw/MKAuGdnfmYlP/xo8Y
	 +Q0cm0GtUm+9cjzNuPrUKZ0p6sqUOPBVHV1NTPewX0xI75J+DSJJyZBucOMF0BZpkKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7D8F1F00936;
	Mon,  7 Dec 2026 09:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637030;
	bh=VUJ/fAr6VNMby11/vpzUa83loyeR1QjtR4arNWqG7FM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Se3di+K3QeV+rT48ncknmFClY+buRXycrn2+qMwVc/opuYyUBKItOZDAaJDsiGO9E
	 YsNZYYTE4P64BAbd0S2U1jAf3bFqa/ko2+pM/sJU4noVXU8vLF/JrM2/i91A/tzbnJ
	 9x64B7Jx18S3GeWKZnikslkp4n7nWPCSDFAi4PmCkMSOCP1uSFUM+4jIrOIx4S7Yxb
	 KLe934QzpOs1E3nlqjvjHJqYqAxk6fh3FQ42gAyXWgR0ZgsazMaZLwfqpFCdw7gdCV
	 +iGPmvo+xRhy16o8l8c5Mo8fF9vR6y5aMqeQS6XaeIUJLtVD9mfEf1HYGSzcLdq7hE
	 HH8Nsd2/hoPDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4317850C11;
	Mon,  7 Dec 2026 09:50:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH RESEND v4 0/2] ir: support IR for Amlogic A9 SoC
Date: Mon, 07 Dec 2026 09:50:21 +0000
Message-Id: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637027; l=1248;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=lP8dWaYvlkNxblzfl6GBLSnU86I9FtR51w4nRbCwyHs=;
 b=JO1wcHwj0NlQbzalaEoyjQZd13fHjJNEiXDZcb9pATWbhBl9Rx5pqrUCmohqKyBaCfCnNJLSt
 ogi7FXiKPiWB6pjt37XfAHwirujCOvIFyiIQgmynqwqJ7DWB1psEayn
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Amlogic A9 IR controller compatible string and
add the IR controller node for the Amlogic A9 SoC.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v4:
- Add Neil Armstrong's Reviewed-by tag.
- Link to v3: https://lore.kernel.org/r/20260903-a9-ir-v3-0-cd471c667c15@amlogic.com

Changes in v3:
- Align the node of group-remote-input-ao-pins.
- Link to v2: https://lore.kernel.org/r/20260709-a9-ir-v2-0-42c21d7a6ffc@amlogic.com

Changes in v2:
- Rename the IR input pinctrl group and its phandle from remote_pins to remote_input_ao_pins.
- Link to v1: https://lore.kernel.org/r/20260706-a9-ir-v1-0-4f082ca8aaf1@amlogic.com

---
Xianwei Zhao (2):
      dt-bindings: media: meson6-ir: Add Amlogic A9 IR compatible
      arm64: dts: amlogic: a9: Add IR controller support

 .../devicetree/bindings/media/amlogic,meson6-ir.yaml       |  4 ++++
 arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts    |  6 ++++++
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi                | 14 ++++++++++++++
 3 files changed, 24 insertions(+)
---
base-commit: 807a34cf91c1d91f2beb3cacef9eaa98bd56d172
change-id: 20260706-a9-ir-354fb297e716

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>



