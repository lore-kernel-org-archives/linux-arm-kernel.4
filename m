Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91714606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SLv3zm7A;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWfXMsMt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=; b=SLv3zm7AZTom8T
	kBTk8SLV0CXX/qEmG6/BWKFmUfzuUanZIoRcgb477BAwYY8j+EYWja9+DroJmLiWJ4ocSgrhSbbxA
	JC5SUHZFpjf5TiOCY9RuXIzw2vpzFvlm25YXMPXHFsEzXaYPzura+0EGdv0n/RlyoUuilMbPy/qo7
	iVM53gvWv0LD6MiyhhyFehCD/LH3kqS3yaAZDh4CJ3NXo/s/CFYJI+3CRE6VQSzJFg4E/FH+rd0oI
	mXH/TsyBQg0IB7t6s66a2s8uDndnBYCh6KhwnQe6SdFUONhY7twCnjfXQcw2nKxP81/cfTFcXDJ4c
	GdGxb36bucSFPgTJcyfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec4d-00000003IwB-1IY3;
	Fri, 18 Dec 2026 17:48:55 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec4Z-00000003Iv1-186d
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:48:53 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1127457a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616130; x=1798220930; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=FWfXMsMta01wC7RMp5MjazMN/A13NOl8/TFC37MiK6g9JN1Gyk2c+znud2AkI9Bkrz
         sSvySkZ1cmH/raF8jyYft8jAVypu20Gki5+M2M4MUf9a1GjS4fl2i9OejWreyvrk+OS5
         WmPgJQI12lbsvP++9zIliLKJHePeOh2dRcVuAjJNVChrSJRCpTdUySxMsMoQ9FX2JjY0
         TiXwCbF+sUqWj76AeW5aQcM06JkSm010/z5ew62BuyiVDA/Rq818ds7U66Kl2JP5MDem
         h/H21M+dU2ym+42KRmmiguI7I+DLOqg/qcV1inUcunofJtSJRtkzjrsqO4xv5D7vkgXr
         quLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616130; x=1798220930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=twGUp1HnMQiYtLUoJEqLPmHaUPVa25fA1ab99AdguKQY8GDTtauxGl4zBk1aHjHlsR
         4E7s/On1WV5XEI+rsvipK0cKYWptAdbVEnjR1nQYrXdryOkOfZ39U9kvbyHvjXK06kxx
         Cz3/MT3v3qUiYUfjAU9X86ZNbUDsheGUdRw8GeyxJwzxlB1MmyLuXE198Zsf8lRqbC6Q
         F+m5T83Lbjx5FoJzoFoOhuMTP2dJ2Hlerk2uHlr2KeE2IASH7f0wBhkPIG/MlXKhcFlW
         wjui1aM9SrwPFapXZp8amf+JSUfgzOgFkndOSfNyl+20vUezlzANwY7pKorBF/hmIrcQ
         gMBQ==
X-Forwarded-Encrypted: i=1; AL+hErHkSwdyu8OG3K3pHNW4VfOPbRobkTjT3JjIhuNgNMcc8/RKJ/Z2oQdiXEn1ka2UxjecR5wgy54GOXItC3eCRI+W@lists.infradead.org
X-Gm-Message-State: AB4q+uEASGZ7kk1/4g+m7hg2BRPsp7LRG7Q9Bopobx1fFvIj/tFR4WQT
	xv+VAOdHEryarP1xgpmrI8RZ/XEnET2+P3hZ17do0IApwfyJswxoxaju1seDS8mGwOs=
X-Gm-Gg: AZFdTZfNHIwr32exN7a9PtJLARYCGzkKWAeW/IplHtwsNf7/WEPZgfP4mtJFsNrWkWv
	AnAwUF16r+Xh+7pAalHV8NGduh3bjXyara0ILytmHLKqX49YFKIcOBPujehLzKU2x7SUtUSkRaZ
	wDwrZnk2KbkX6r/ifJ35tuJ+oV8QtjbJTFd8bbyAES1QdfWPA8MvEyo7CwyjUqS8o+DOFyRE504
	k7rFbjM+86ldecqnHVdZ7+E4Ygt9Wv9FawXTWIyQ8SZBqKoqUhdZMYsd3vW8UxjWP6ysuZU0MyI
	NvlP/VbhlrvUlonYaXc1uNEoA+JJuTigpYbOZOP7znwrin9RETibL+mjfGmZ3IDwjoZEARg3pGd
	nWEbGACFwRnCDzhnGuuxhbevvGoHAOjVMQOGA2zojTkni5WDsoZcDVQWvDWf6mC/BtXhOLM/aYB
	0y7NEtYi//co2Tjpha1mtkryFRS1S91M5vAvzYIIHrThmY92tm/oYbm0fFgaOIe1F8zsWSq8+MX
	Hp9XxSj2WugAriLB6u7YA4RomQcGegW4P9C8Ma+YaQq4SODUJyXxJW4WxNtiQOh1Mkv/+MVmazd
	EmlNAsxa5takhCBay1aER+QQ7/9MfFsf5UG6OmPxIltKiFk=
X-Received: by 2002:a05:6a20:7d99:b0:422:f2a1:eb12 with SMTP id adf61e73a8af0-429e9fa2f78mr6704741637.69.1797616130378;
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce414feb059sm570181a12.10.2026.12.18.09.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:48:40 -0800
Subject: [PATCH 1/2] MAINTAINERS: update the OMAP2+ git tree
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-omap-maintainers-v1-1-a422a3e440cc@baylibre.com>
References: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
In-Reply-To: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=791; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=M6fy+lM0nGkxG913jtMqkyQoG8fCO6TCKFvLBC+qexU=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIAFOHmBtSnNVAmMyY54WQOdSDqQCALAbXSw
 dYJZxm7QriJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZSnEEACSrcpD7NTDwSP22NiMPL7WC5NvhIf3U+0sPExBQBZcKiFIVrn97LPI/52X6zTj584Kp8O
 wKslvYv5z2FClPVoUQukNuf8uv/bJTe4+3UpqNrxk2wCtJcw09DWxugyrVrjITX8Ir6pIBTYQUG
 6OtLssE1MQOFsg/o7q3tg4Rqxl9Kad/vikE54rWyEd4NzOz3Q/LorMgMHuamlVKmvTosXnV0SMM
 SiphJoH9J7fg7/TyBNiJ5tixl0MfmstnStG/ZaOYU5SMapujASly0ubEZ8hVsQ6LcW8H5L3WZlS
 YRLa5710Gj5DciLQJAksJOwz+pJ43cqKabzRl52g3e+8J+M3rtLQnhrf2wn/FDPamzqpJQ0oghb
 vlgydYujr/uyyHwJTzo8yum2WQAMhteh5WwBzy8uo95+AZnnYmPMksWSJNcaqgupUBxuWVgnTzo
 XaP8crGqa252tzgfKF7575fSYJdBdqspGVveOqokJz5LKaQh7uGOeSZoXp7ehjwx/edSfNgiYIU
 I0kd3rKjudvevBkJaA4d+C96m/MJwFTpj6MM3e0pSejOPkXextpV+rxgjNeJ12XWfUwFB6Se1Hi
 5Lpi1NKHQy+GMv3Z3t3pig2TkpcklXJdJWUImE/pS/bGkpY44CdK5qF/uILkfDDx8+GMhrJFvSu
 f7k8M+iN79NsLew==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_094851_314068_90738BCA 
X-CRM114-Status: GOOD (  11.60  )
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
X-Spam-Status: No, score=-25.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OMAP2+ patches are now queued in khilman/linux-omap.git, not
tmlind/linux-omap.git.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..6e70c18357f1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20542,7 +20542,7 @@ L:	linux-omap@vger.kernel.org
 S:	Maintained
 W:	http://linux.omap.com/
 Q:	http://patchwork.kernel.org/project/linux-omap/list/
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tmlind/linux-omap.git
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git
 F:	Documentation/devicetree/bindings/arm/ti/omap.yaml
 F:	arch/arm/configs/omap2plus_defconfig
 F:	arch/arm/mach-omap2/

-- 
2.47.3


