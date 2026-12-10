Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2BC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NMT2V9+J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBTETnIH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=; b=NMT2V9+JHvCag3GE8znnWer5Xd
	a1gpWyqccvvJ9BTqa8WyTMW98dR8q15N1GD3FNTkG4eUa8sov+AWsDNSYteT8n9J1FWFvS8Zf3riU
	FNDsxq4FB4G420I9aJqv+lDG9sZoYYzk31lip8zUO+0TyrpilbKgMCBVzow9QwBEtFpI1MciL9Vmf
	bqIC3Merkf7tYcBpS8+066/dzpkxriAfHNC/1IypR+Guka9NS364V9JeH5s90kPYfHcFW3z0O625k
	7z867bFKf6QAShzMPofuyiJC8skn6kvNQ7DEk5DjmjYJ1ID7sUfEWhzU7t17yEYhL0uSC23ycd8Ww
	ZZlyQ1+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl3E-0000000GaOP-2hLp;
	Thu, 10 Dec 2026 20:47:40 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl3C-0000000GaNw-2u4h
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:47:39 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so332462c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935657; x=1797540457; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=dBTETnIHessy01HIqkK+YhkQtGv4QnQUa6HVhvtCV5UjqDn/SdCLg8Vo2UvcXQm6K5
         0BR+0Q5p4ZbnVCAjMVFmF7bEK16SXvkMyM+kPPdOA1g7gwHuG1gFToDqMWPBQhp+20mo
         h7o+ihmhnOVhgSy+UobUbHeGLgOw0c++kRSEVKXOoNv02nKJjyEHZ/Sg/4OgnAyzlA4+
         AXuBIBvSYaqRG/lXcK0SNFSnkO1iMNz9nxxaVCxbGy0hwTJbskSQ+xZFOy4shrchRLol
         3CWoygiVrvh4v0kuYl7U7LC89eNEjSK/rcY/BAC/8lJsCtsAk/bkuNzBLU6MhzyK13dw
         mDBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935657; x=1797540457;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=YRSowLV8XCdhioq/Zsj9UGPOyNa+xNCdBBlS0OXtiGPhHMM2dmn8bGWQuffFj93FQl
         tT20qd3D0ovFBZweonwHnxWnqP9+WI4bYKXeXQ58z6k/CkbXK29dzNXPfrE3uodAMjWH
         4OypLvF0Yyxu//aKPPhn+Y//4rTp1wsY+ifhNfd1NhC5Zg7EFpbPL9N5zXTNuGtkssDN
         h27AleYEl56wYe0QqaM66u6cGzSfJWOtbSnZxdfuQs9suHeYuivST7ZiMx6D3osJOYWa
         +hrIlITlovmjpV1WZZKBJu6jHZ8/2EV0717PwCex3/83tMhYVo+NhCbAZa/C2e4dhPZ/
         sQzw==
X-Forwarded-Encrypted: i=1; AL+hErHrR0/9T7MyjLdWNTYN29siIyIGiIw3Jm4SM4OGk7DKONcQFbSadiYz3peAGkgUOF+w9mps2wpnT+NXh9D9rdtS@lists.infradead.org
X-Gm-Message-State: AB4q+uHLdHlIfyvI1/lVSwAUHF77g6c2FHxdnkwqwaY8tdhamHm8Swf7
	5wzNbKebgpnxU8QCYADHA8W9ZzWlbs2xHt6DrR7ujwcQ4W3XWZTiu+Kv
X-Gm-Gg: AZFdTZcks7HjMPxOt2j19fux0q9nFEp4BLkgNauEdsLbTkZnAQjJYDFLqJsafe+FMkg
	3iOqqbYglVJnHlTvaj8qD5X5RUduTzzLdDlKu9YDt8pSPnak/fxqUTSYo3GtCH/90+SYSAIe+1H
	cDVAAlxq4UM98OGQxMIn7hgDHBkm71jjHkK4PMS5yR9m3M/rAU7Gyb8+k8So6kyD/Gd8VvPyf9J
	fwo2XKrFiLOD7/AJ5IAiIbyzMT6bqqP3KFqdruHgycpQaSoXF3CWqfEP2PNTfjiZ8EBQ100AGSW
	N7/8x7QmX5lkTDiZls05P1LE4t4+2P2WhIVYpbMs3MGhgOnCR7WrXrlqYpOlyiAcgI8UGVnCVii
	Ktjbh9rDw1DMws8DhYGKDo5KmxYSOFRCMD6zO66pShyOuazxbxGbq0IanCc7tlIRdsWCig6DwXZ
	3lfETn0AO2wS4vc+rcNehXpKzxGy8IIYjx1Y1IW/wdoB/vM8HJCpI869WeZODBv4TWdFwEBAEdZ
	K8oc4TrrAc696Jl/g98fl6oap12MNWylh5viOotD2MOXUm67bQ51YGEuUbEVjLwMpXzje1KAjoD
	aEnB81PrSslPJIBrazbaypiji3o3aotwJw2Yx1qb2ebW/V9s8g==
X-Received: by 2002:a05:7300:a49a:b0:387:492c:9c69 with SMTP id 5a478bee46e88-389e36a24f9mr300765eec.36.1796935657124;
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
Received: from localhost.localdomain ([205.254.168.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168cbc24sm193185c88.9.2026.12.10.12.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:47:36 -0800 (PST)
From: sindhukapuganti@gmail.com
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sindhu Kapuganti <sindhukapuganti@gmail.com>
Subject: [PATCH] serial: samsung: Fix clock name buffer overflow warning"
Date: Fri, 11 Dec 2026 02:17:18 +0530
Message-Id: <20261210204718.290615-1-sindhukapuganti@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_124738_731487_F526A4C9 
X-CRM114-Status: GOOD (  10.94  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: sindhu Kapuganti <sindhukapuganti@gmail.com>

The clock name is generated using sprintf() with a u8
clock index. The existing buffer size may be insufficient
for clock indices requiring multiple decimal digits.

Increase the buffer size to accommodate the maximum
formatted clock name, including the null terminator.

Signed-off-by: sindhu Kapuganti <sindhukapuganti@gmail.com>
---
 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f993e2..2578924680b4 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1335,7 +1335,7 @@ static void s3c24xx_serial_pm(struct uart_port *port, unsigned int level,
  *
  */
 
-#define MAX_CLK_NAME_LENGTH 15
+#define MAX_CLK_NAME_LENGTH 17
 
 static inline u8 s3c24xx_serial_getsource(struct uart_port *port)
 {
-- 
2.34.1


