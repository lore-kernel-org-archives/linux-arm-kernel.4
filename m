Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D4F606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CLUfFbZp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffr2t5f5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m4fbS+XrM+flGbpLqBnG3w2xIuxiR9WbcvqACkmHtsI=; b=CLUfFbZp3XvYmhohfnXvcfTwXa
	UFa9R+vAZn6OVArb0Imwa6U21o7WW2hX/wjcHS0qNbE4rn18N6N73PWinikKQOkfzVaBGZclJEuZm
	ZpQfpgXCa7hFlV8Aqi+4H2GoVnbg6v0izx5NY0e+WJ37EuKvGZiX56YiRYwlYDDJ68fr224ObiWBU
	zxU6rZMc/ZmHJ/FDSsDiUf0MB+B4kaQrh37t8UvIBTnYQFtNLTrWiE1MepmgcLU4M2X+ivFBBAbrg
	ehb8VkJaQ3s0XpMvlyXan2zH5qas3ZI0fyRQWoqfb279OtUuspLnulKlSgRIVJfWtis6dK62iQHi2
	akUIRjUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjgu-00000009A0v-3N6r;
	Mon, 21 Dec 2026 20:09:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjgt-00000009A09-1HR0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:09:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73C6561B1D;
	Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883742;
	b=r979bLh4S3Xc/SDSqJTEiZtI2f8FI5xekCagZKiUxuHDaI26Ngm3h9q3Kc8MzczghQ7E
	 EYokPb/FiGziHCUQRr4nJxOIptgSLdH1+fKADkxLaOrxwNk54+5Zv50Lg06bSXHtv880f
	 AgbCPKgQDeMtjgHPIxmU5LuL4fuPGzE6Xz22PI3e8XbhsPMOQgfodcMmbJIpddgZLpKOf
	 U21eQxkhFs99m1dKQjq3O3tjQ3iGZ7uhncZYlcq9EZz6Qmw3YgURO+E/SDjfYaY9lV9x+
	 8P4m3XRsOVoLR6Rx2KxlEVch2D5goZC+ymyMna+A/tP/v5O3M19P0CJNTYBc4z6G1mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m4fbS+XrM+flGbpLqBnG3w2xIuxiR9WbcvqACkmHtsI=;
	b=pSTR4NNtuDq3TSruvHEUmDF3uarMG3P7hIDHJiFrVuNguzMK/dXj3JfcxFhjfCa1gQGy
	 3cSTtVhNpHWVJPEa0m5+I30HV67wL/4CL9u2i/KkuHYGii//FV0inAYZOvzS2B3misRs5
	 dBSmqFuxyJ/1l6+8E0hxp3J/81Zx2Rw5bMYCCZ/gzLMX3+H+5IrmC6LqAvx0wa2R/r529
	 ltRBcWNTvepDGkPFKRKIwvIPLl8iZr21W92cN9divQSzFpLhLSvfll96GXoV0u4pReYxu
	 J37gMtB8PMymMKNpZjrGyMPbWg0asPWgEOWzraHnv6HPSlTZUiVTjsjyGMdQxK/kpiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98A311F000DC;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883742;
	bh=m4fbS+XrM+flGbpLqBnG3w2xIuxiR9WbcvqACkmHtsI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ffr2t5f5TpnPMM+vl9kv5H2Abu+aGMyUxagiNNYtNhKLhYYAeq2jCzMF7clsWEOCh
	 uuNEtTOT52IGnCqoJykiGn86u1MdlGtKb42Tt5ilM6sQDoqaVeqFSFbdOmFRh/P/y9
	 w6dxJCDFGQZbZhAaOS1y7m/km4ogoDLcAfoGHMkabwr3/v7/Fn0VPP0q17I9UR/Kbd
	 7+Y7qs0msl9EJBCk5h6owGn3rVebjfa1dQwzinZZ8SluiSZC1m4nBl/zYqA1ZLRUFn
	 Yp8aoGr+99sDnYCSwCTycEN/ZE1OihRZDQE6XKi1jLcKniq6T30QENhIlQMYhwtP2c
	 HdECXXeLD0H3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22C2456443;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Date: Mon, 21 Dec 2026 20:08:57 +0000
Subject: [PATCH v4 3/5] dt-bindings: arm: samsung: Add lucky7 board binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
In-Reply-To: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aiden Isik <aidenisik@member.fsf.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1082;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=KIVHw/Pac2ZkO5MO3vGvaO+9RycAxkMdDX+jqkR4vMg=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdbHeGB5gm6gEgSYyoGkv18tPk/urhG5yhrl
 EYrWcn5sgOJAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHWxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+sbJQ//fC6TokShHcwaIeX3DWuDguHJ7IpwX/E
 FWIst9RuJy6N8kdI/V7A47HyH29mzONslkJma2fVGyNOxGzSmoZBqvy6P5uvaBbcYeeSLWQHvnW
 wzC6KFTJr6XKSKAoHDLvNOI7d8xrKLIRNIxRkhE1yYEIsCy+WqvREwfIaH3oECPR1/F7SokhYCH
 qLMZncqSxaSHR+eYoELuC6N1nfcHI7WTXFRIA1MhEwERKSoIfztMLlRC727dU+d3rlHYYzdLGJz
 GOsNJV2RWvWiEeip5ZYV56mpJ24KFdvjUHUMMdO6/iIsT5bqP9UyROZf6HAkznAQAOXtQS9q0Zt
 kdDtcqsc5VCRdoeB+Zsq3b3l1Aw1xd/nRJLf8qIWgSn6X4cgL6tLUhV1nx37XfQKJrB3Tb8z+eI
 r1jh1wGOyIZa5BnWzhGEzDPm2V2SlzurfbfqDYjzsWj4OYMnlrhjTaUH9EiITRUwskOuCbjRpXq
 Q14I7zbGzqwtFKIwlceYXVs4q1l2HlluGhRK8RTA4wUKPxsmDkIGWW8C0afABV8swNq0mlWwe+1
 wTbQTy7S3Vsh5uplMmKH6PDTRKSX/ZaJNBY1jO5SdRTTlzmk6e5+Fs3U5FHMfrgnSk4ZQ2/6G94
 mXalf3WCy/ImHL7wY7jJQy0T70q5Ozj4lBW4X8/CgkiYhUTGn9nI=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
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
Reply-To: aidenisik@member.fsf.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aiden Isik <aidenisik@member.fsf.org>

Add device tree binding for the Samsung Galaxy Watch FE (SM-R861/SM-R866)
board, based on the Exynos5515 SoC.

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
 Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index db19a686f490..4c5d95f97e71 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -207,6 +207,12 @@ properties:
               - samsung,tm2e                    # Samsung TM2E
           - const: samsung,exynos5433
 
+      - description: Exynos5515 based boards
+        items:
+          - enum:
+              - samsung,lucky7                  # Samsung Galaxy Watch FE (SM-R861/SM-R866)
+          - const: samsung,exynos5515
+
       - description: Exynos7 based boards
         items:
           - enum:

-- 
2.55.0



