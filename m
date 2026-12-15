Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07037606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aVCWbo95
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hHG09ytf0/aVOqKN8OMzCNgEiod6raaqnnbjvwQWMk4=; b=aVCWbo95+rxgZf
	xstut2Qk9s4l46S0SHxhGwuHi0wNGmeP3vboH01z9csc0ffOzoO3hizx8TZRfV2zv2FFNS6LUO4nP
	4yDA3RZrRRZbHfPFDze1MAKyhhN+9DtoqZr3J0yDaxlN8hOVf7ku58qtNPpd7/6ZgFIThollRrXCu
	QiDlUrl0vk5ydQOl9ZwQOLimKiYdqH17MspjcZPA/faj8YU8+G7WEhAftcBj0ExPnlorbK3nqFVZd
	fvQaiYKBbrizcb6sldC3G2TUCeQK9OWK1TJt4L7+C2erR859fztJbkP3RiaTzX+Cfx4cGfK+JkyId
	u1Y4040fNgB6jeD4EBIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEa-0000000BkVA-3yUC;
	Tue, 15 Dec 2026 22:43:00 +0000
Received: from mail-wr1-f42.google.com ([209.85.221.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEI-0000000BkIW-01A1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:42:43 +0000
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so931275f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:42:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374560; x=1797979360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hHG09ytf0/aVOqKN8OMzCNgEiod6raaqnnbjvwQWMk4=;
        b=c6THzpE4/8qZ8xISbeH46FR2nlWk6fkAafO5OtDDeddkYBN9OrgRZAFNT4jTOHLVhX
         2Ku1GHr3w9qcC0hGejbv6/MXl3CX4p14B2AnKKUipP2FLJ0qVSw4Rpp00tkC6xjU5RxM
         swwfvWeTKmMtFFt2sITvs428Jl0TOw/7WTPWHkGIK1ftTtSuZnaVeZwEzCDDPmhz1RPg
         IYtDEHuSzOmCREaMipoYIZ0pMf06XK/uA1oSiDJiwdOW1OAiD91de1gxpnu3h8TKDoKM
         tpA/S170f653WA9b0WySdjPldunEz0PUhohN3CQVv95Q8KIY4TDikRctQ1lv1EYI9XGr
         cKGA==
X-Forwarded-Encrypted: i=1; AL+hErFZ+Y4QYiw7iiqI/l/qik43ljrev6hKkIEYHaEByl1g+DtxnZobgPtaWI4DI91rvvgJF2HugC3TSRiKyjfrzDjG@lists.infradead.org
X-Gm-Message-State: AB4q+uGgXFI7ypPuQUn1ZAZcZ2KXa3l1lv5BjKaRaTWPDaY52V5h/LGJ
	Cxw/mzm3IvPm/T015nf8xndphyIcg3RWUGFIChnq9ke/A9jPyIN1iiXO9Fpm1w==
X-Gm-Gg: AZFdTZcluhP6f0hTV9X87v31CVr5emzvXb5QoRjOl+CelF7itXlZFzpapvhxBm/lGSs
	1J6dLyzXnEDbCIXMX+lAjeiX7Yh/7M4PZhu4kmKZN3e9zhKKSrK3ihFxnAmDlZRD26N/f8n7Gmy
	XJbMbkfat8CpQIs4xm76Ze4xAac32gno503VPNhjTPDlk5OItnDz1c3gVRFQGqYvj0wDytQwAtf
	zcsA+6VVFsVCXaSArBI5yXRNcEkr4hm0UzSRQb//USNED8hrCe3aKo35w5hiVEcJyabSMHtat5s
	I6g9kcQn9o4uEUiDoaz+LdmxxTzCDq0Vk6Pjla1wMotwGIlpckYVK49DFdPv9ia3lqZ40UMBBaV
	7BuuoHB9rLMsVZl8FDCijmwVxxF3SHOuq0EwA1tURFYviBirgvBo0DF5h7VUH3Pqtrdf9qTsdKW
	WhTj10cXXJq1qK4cFlHeacWm6kai81O8dXC2s92eTfliZTfMW1r6/n3/Ud7io44SWyCaHRxgCwq
	cnf//9vcUjLVdEwWv3P4GQMiA7C6mMBAy9l0THHKC/6Ef8cWN81qRzRMvc3YN5NW8a3EablSg85
	gtTWKu600ItN3CTI7qokzDCvrroRTgoXkOc9uCR8wrI+sBOcI4D/1vZP1BDrg64QFhvnH5Xt3z9
	4mAAyf4RnCMwc6kR5mGWBfJFq
X-Received: by 2002:a05:6000:4914:b0:4e9:94b2:7bf2 with SMTP id ffacd0b85a97d-4ea7ff10bb1mr468534f8f.35.1797374559982;
        Tue, 15 Dec 2026 14:42:39 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:39 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/2] pmdomain: amlogic: t7: keep the eMMC and SDIO domains on
Date: Tue, 15 Dec 2026 22:42:33 +0000
Message-ID: <20261215224233.292859-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224233.292859-1-tanure@linux.com>
References: <20261215224233.292859-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144242_056884_D2049FFD 
X-CRM114-Status: GOOD (  12.43  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

System suspend switches off the power domains of the eMMC, SD and SDIO
controllers. When the firmware switches the eMMC domain on again at
resume, the controller does not answer on the bus: the first register
read never completes and the whole system stops. The vendor kernel
keeps these three domains always on.

Fixes: ca75e4b214c6 ("pmdomain: amlogic: Add support for T7 power domains controller")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 06603a72af1e..8fd07f63a9e5 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -353,9 +353,9 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_MIPI_ISP,	0),
 	TOP_PD(T7_GDC,		0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DEWARP,	0, PWRC_T7_NIC3_ID),
-	SEC_PD(T7_SDIO_A,	0),
-	SEC_PD(T7_SDIO_B,	0),
-	SEC_PD(T7_EMMC,		0),
+	SEC_PD(T7_SDIO_A,	GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(T7_SDIO_B,	GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(T7_EMMC,		GENPD_FLAG_ALWAYS_ON),
 	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_MALI_TOP_ID),
 	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_MALI_TOP_ID),
 	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_MALI_TOP_ID),
-- 
2.56.1


