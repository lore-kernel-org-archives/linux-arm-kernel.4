Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61098606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 11:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tgyzEyVA;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ywQA6gnj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wSZNYZQDd/nzcm0SvNvDaQ+vIcmggIRQ03qqolENz+4=; b=tgyzEyVAG4vmJS
	yXJfDT2FOK2mxCb+/yhgqlSTMsIgwzkzBWETAXpOeSQdQAXu43+yNfgGqmyx8ehdTCh6+Iovcoik2
	WIcFF6krkBdK1L71p0vQGC31kkyFQlylgixmwO5owPjACcjuwwi/gQGhnZE9wMEIeknDpjQIb+k4w
	TOmSyZ79tzG5Ca54G9rz8LUmCV6foqh92eQtlJoSrp/gqTuJoZbagnryGyaYEyzXAOk/bIZECGB5a
	dIU5svuOQhABkF288tQH/jzNtHPdxqzWbaeziyOIuOQI6WXMyTY0eJ1cidvW/JLnSlyfHJ/Tj/SZ8
	CbfnEcyHAQQcPy+JrTvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxLS-00000002SVg-32BT;
	Sat, 02 Jan 2027 11:32:24 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxLO-00000002SRa-1F5W;
	Sat, 02 Jan 2027 11:32:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798889536; bh=wSZNYZQDd/nzcm0SvNvDaQ+vIcmggIRQ03qqolENz+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ywQA6gnjdbICvfKgTy6zUHaGFm6TJVlg8fL8Y7p2C09Eu3ImUa7pYnjUkA2pQdRlI
	 KaHb6vc6+birgdIWwiSuRnay6C2f2xAAEYyXn6RhIX4aNxQpqebQH8ydNoukcebAE4
	 L5GIjSsLWmJhU0Q8AOJHgJ6eFlulFQXO2+Y1JsBE=
Received: from feng-VMware-Virtual-Platform.localdomain ([171.88.96.234])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 80523A75; Sat, 02 Jan 2027 19:32:05 +0800
X-QQ-mid: xmsmtpt1798889527tsj2rv3eu
Message-ID: <tencent_68988B20BDBC1879E56006D36E1ECDBE3C0A@qq.com>
X-QQ-XMAILINFO: M+CCxu5Z1xuSeu+OtCDusd0yo8KATJH3fR1GBnhEVKKpFXVl6/w2HP/AYlq73m
	 rwUSJbSlMrYpFZO/wgTNlT25qenC3LIIaz8RJ4Uk3ClXJ+6dAUwKxv5pHkaoT6AQAvjbbmZbmgjH
	 jGe24u6M9gpH1lfPmkzcAfl/OoctQ9dhVPDFI/Jhi7iH1Knq2OxpAfwu01pWXjreadUZVnjpiDpQ
	 3PXrv5VYXbyhudM5PKVQqvrGYWraPiLWo3MNdy5pu29KpH+WyT8HXGn6Urg53B7sUUXl9LJ49810
	 cMbXdDi6Foh7RTvNWtBEEX89ZeQhGbdQpF1xOCT40mOCkATRSbwWrBFnskecXzixCAQw6bV/knmF
	 DaI6OmM5JNdI41yrShYDs9zu1ttVi4NVWMK09+icdaeEvava3eV872AmmWgA6mtyREUutaDIQVVJ
	 W01rtvYpwRvwjR5DV5f8bFFo+1gD/PHEU6tlGXwu6Kslnm/OJskb+5I8T4P4lH7klg04zXnWhf/i
	 AKrO1Q1WCO9UvelRLx9DDeWYPwhOCO5qZ3zA8MGdyY+8JNJwv9HXujqCiFXJ8zfIsEOCioUtwX+q
	 GmmDTPm7nzOS4VAphlB/kJRDvrc8QHsAvMXmCndNnDxM6sDapZq3i4tDJ2+73yk4AKhdwy9Jr2DQ
	 B06ElAYSoBPR+YlB6myo50F46y+RIpkBul8pjYEKno686geSLXyeyw0JfwGnvehdj0YJrwMPnvkg
	 2wuKSLNf21phfzbj2ULqQPDkwIBxUZo2nPauvs2kD7mXbPa0jSpyHRQ9wpMEEsRSy9b5aKVo6GUi
	 8pKaYkXx3OLpK1+5tOmjQBf5Jefh8q3qYVAaf0rniFWlvUtmXlgyxfnklxfzt5CNqfJmoXekvEyP
	 glROCY/x8TTizJrtuizNvIPTYVjfd4K90og0H3gfOp85jJMpPGFaywD2kJ/i3H4mWWLmUofNVrJv
	 Jh04oBs56KsE3Y6G7hqph9HTQMk1tcxNCcCF2UmM8PcXTlbaOF6FB4HPmICCA6CLN6Qc1gF6N35o
	 mmfZVlF99hvH1hmUVi+pVVZggRjTQzARgehgdnNfvURSBEw+0gqDXBVZFf6hY5auWGYTSBMzCkRu
	 dBBnFd1Q0G5GJQ4EFZtp7pibmIK7sZLSiO7i3potYLfg/+YosaAf6cTH28Pa10SmIJhDkB8ZcAK+
	 FPiRk=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: HaiFeng Zhang <3168522529@qq.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	HaiFeng Zhang <3168522529@qq.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: document Firefly AIO-3399C
Date: Sat,  2 Jan 2027 19:31:23 +0800
X-OQ-MSGID: <20270102113124.114108-2-3168522529@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102113124.114108-1-3168522529@qq.com>
References: <20270102113124.114108-1-3168522529@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_033218_762873_C1CADA23 
X-CRM114-Status: UNSURE (   8.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible for the Firefly AIO-3399C board.

Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 687823e..f7b55c7 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -173,9 +173,11 @@ properties:
           - const: firefly,firefly-rk3288-reload
           - const: rockchip,rk3288
 
-      - description: Firefly Firefly-RK3399
+      - description: Firefly Firefly-RK3399 / AIO-3399C
         items:
-          - const: firefly,firefly-rk3399
+          - enum:
+              - firefly,firefly-rk3399
+              - firefly,aio-3399c
           - const: rockchip,rk3399
 
       - description: Firefly ROC-RK3308-CC
-- 
2.43.0


