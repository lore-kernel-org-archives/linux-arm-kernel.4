Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099DB606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 14:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LtYVwDga;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2pV9Qkg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qgtQoF5qyMBjYRXy5z5k9OF6RMLq3tiq0LHjy9/Qdl0=; b=LtYVwDga5xKKu1rfQej6rPvf/h
	gH61+3ExetvX2to74V1x3Pnl+1++qZZPEDxzt+7KBcKszq6S6Xh2G33Reo4RVpAv0l0jouu2ef8oU
	X/HxaMyaWZZuPkrJexsieN9u4UfalQA75gn8cR7w7mPjf+JOjQqEky0fMrp7VCG8E6r1XZHqd50DO
	8sjhE4eG/+PVIK2kXHKEyWHexgta4LyThgDo8AckD8fsDgAmQVS7PFI0VNm3d5kvOjzkyAiRdBmnB
	5WF10g5jjLbNHaDO/i1Y1+c8OJNTAK/Q5thyIwnPRuHpCFO5zxN9CbzHTEhv8YOd1nN7pkvXzkQyR
	VidTMnkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO2U-00000003AIS-2yCN;
	Sat, 12 Dec 2026 14:25:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcO2T-00000003AI0-2cjY;
	Sat, 12 Dec 2026 14:25:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BE7644217;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797085529;
	b=q/x+myLuhNZ7n4La+Yzzf8NLQZUuJfJaEY6wHQUT1oHDszenKFgA22GpzzpU4lSrWM6P
	 Gcc6ackaeJmPdseiKhlIHmIWEUiGzTJi0D/pIhjgQIaXleP35si12CPJus5azgF6JfCyF
	 8KE2KOHEdO/wXA8rksrs+5NkNrjqGTeV7ci2VXsC2VN1+L8wxZ4wQsOv6bv7zwLjXAfWr
	 hrCYYVvWjFOlFBPb/iupGMsyEfExiWllUo7PKiCaxxDPJUmpjlQCf8cC59Gk/9veV7Tzw
	 Pw9ntSdC6z6QUoqRIXmqvO468bGXclhKV1eSmtvgzl66QCzJXMNqOo86MGzm1iL02Uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qgtQoF5qyMBjYRXy5z5k9OF6RMLq3tiq0LHjy9/Qdl0=;
	b=qffXHesNzlxEkMXMq3uvalCIOVI8EsdDA7IGjhkdyIw1ocF9RWug6zBogaOzyKPNoDRn
	 dzEuVE41uc7HZvN69WhNrJoHVEgXQsvDECkudSVcg3zQcEPRKvQeUm99CEcakMI9oFKjF
	 M43wHyDVCp/qra5OA35wdbHi0QxAeI+0QAMKFRmrrfWgsUGxPnx8nMo/NHKK5Zf4DpCak
	 Ec+wg+0tPd9wlAg2d/Ytq9SiUMDuePCZqlUpJfbBVFd2Y7AyMv6hc/la2Fhm7kw5GavkX
	 8I6i3+3eIHCi7SKZdoB84U2aaKuNELL/tpqBz0mPIWvDUB2y8RxwWOXxyL8teIw3jqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A01101F01565;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085529;
	bh=qgtQoF5qyMBjYRXy5z5k9OF6RMLq3tiq0LHjy9/Qdl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L2pV9QkgNGyeEiERXBAUhbHoTqSiPyDSc/gfr55u1PhufAh19U7kb0GaG8dje9/Zk
	 bm+4hCP2YWKayHZ2be9qIX+uGDVFRlH/lUFThLVwFsrQvfaX0nRY0NsEcRfgkbCNoE
	 cbZO59c/AuvgxzausP7PqB0BUjIXaHUFbIdVPktEziY6KbR3/3A/Irbg60yAny7DhJ
	 rbBrbFX5GxSkIhlQLFWfDATtD/YnPhauJl2IBHDB0H0ogNd8r7XCq8s8Xk3AOJQGL+
	 gWioIYPJP8CIvlYf7F0LQ/4F4YVRj2vEbmSoRYrG3Zm3s8VE6EG1yDnPwitwfgHplU
	 0U+lMQy7j0D/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C33C52EF5;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:24:58 +0100
Subject: [PATCH v5 1/3] dt-bindings: pinctrl: rockchip: Add
 input-schmitt-disable property
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
References: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797085527; l=761;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=jHkRB7OoK/8tXRFC1jtryilqc6xq3Yqf/IauMjlWxCA=;
 b=Kh1gxbJqcv1mwP7zsuqDe45i64Jcsq/u8xzoMOAIVouHNFMXKIRokZIcjm6TixGpouX9nh9pB
 Rxj+KCc1DhaBbWMDuETjU8WW+RZZdmp3Jpu9nAoJ18y0oPpqFpv8k2k
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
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
Reply-To: joachim.eastwood@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Property is already supported by the Rockchip pinctrl driver.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
index 81747bb530569..d3284fec7cf40 100644
--- a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
@@ -109,6 +109,8 @@ patternProperties:
 
       input-enable: true
 
+      input-schmitt-disable: true
+
       input-schmitt-enable: true
 
       output-high: true

-- 
2.56.1



