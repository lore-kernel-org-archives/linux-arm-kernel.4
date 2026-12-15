Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED32606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jmHQvMG6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yDtB3sUIUVDyFU4mDwXtt2gK8b5/ZhjqEXUx6mNUk8E=; b=jmHQvMG64BjpFJ
	TksNipirJHCc9Jo5dhCmFshV1pwMFuuYRP2LO0wPi7ezNBHijjfKp3IPug8QJXtzetHcdMC6kzcH/
	yjcagr12D4/Bw2kZ4NbVLhcseT/JeWztXDKVQaMQeDDj6IMl6cL3F3Q4Uu6c0Ausm2uj4aghRVPLM
	vweczVPI1rOMY5tHw2KRf5Yxr4W9b8yPG3SQpZdcaHODNMn5UkT1MOowvhzaR0nE9dl7ECDlspF+M
	kt/m8gwtCL368NS7Zlbb31DPLWbSmKhWHiscswTOQX/NtrSiWmWK7cAtIlN22UU6zjuITY/pmWg67
	qC1janh9ZpkoLwLfpS4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCb-0000000BjXj-3C8H;
	Tue, 15 Dec 2026 22:40:57 +0000
Received: from mail-wr1-f51.google.com ([209.85.221.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCP-0000000BjMK-2MrH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:46 +0000
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1070906f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:40:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374444; x=1797979244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDtB3sUIUVDyFU4mDwXtt2gK8b5/ZhjqEXUx6mNUk8E=;
        b=NAcHzzdsccwi8y//5kQPwBBPxnHweGgy8hUJElh8MLMUsO7WHnWLQKXIkHEbzfvTn2
         gxlB5UV0RQSjJSPGUJKdr07bvj2y95sEAOOMuEFfi/OWa9GqYyElIp6MRf3ucsDgOb+e
         YXRP7JB+jv2OEUEyqL1IHpoY2B2aB8JL1aD9l4HQnMm7zytc851j0mOkC9asb0Eown5c
         +oUf6CI4KyDjdZ9ed0KAb1MENT9X8XJ3BtEB6jmOiN7onf+NgcIXsnpjC3wxr1AXEo8Y
         yQqkWFOMHfxwNNJ3pyl2msr+2lH9zd7UGBJOTi+AdCm4l3+JUSsQmwqx98XdsCQwPUJw
         ZVqw==
X-Forwarded-Encrypted: i=1; AL+hErH6m9C7hfwijRWJ3ItckBZWm3lj1bm5HzbG7ONUzigvBLBg/CDq88iEWcEv5EH/IaJ0HZnYLocOHGrHQR60kd5I@lists.infradead.org
X-Gm-Message-State: AB4q+uHgHd4s9mn9cgttFC25MsuBh2yFmNeR0DWDZopY2KI5FN8rUujW
	bJpKdl39PcOrogRIfWo5k00wXtpXPX7clbHGt50Rg2j0IYYrNWL30uEa
X-Gm-Gg: AZFdTZcm7jrJrSkvpjW6IcGT6NSZXJYRIeBlAcZj49GmYQzR24ZUC3eLP+rfn7+aFz+
	Yo8Zavq01hgy311iTbCqPoLJu4aAme/G+yW+6oFAl4xMTEIshSTBPy6m3zYvlCzvW36J3t9G++C
	vLNIFXiKhK2XlWDYgJuHFCSnNMhJvRy4hZn3Sv+BIjjCyH1m/cNn/AEFlMs5/1zKgeslfMmZxmF
	lfZzYfT0iaOWML23V1QqObcYoJkXC4dE7jpCyCL9bxPxCL2JYukx16fomvjsbsZrkkzx7WqSCz4
	UQpNeZO94JokguuXExe2gKXn5W+9aSPiT7igmms97yGul7racaAMOMXv4N2TDmEqfXMs3V6h/sN
	b/2zbGoX+cFQgba58uN9dzmWnItPsyJVH7E4S9KsHUq1kfMLnVxrJOlPRJMEtZFLnladqm/rghr
	b/a3M8YuIYMKAPlDmg15+tHm0Ii8sZnhh5182E9fj0WsZ5F7M/Lxue8O9JYtabX+4Qb71wazrPW
	8Mi6jW15gAUcYUk3aaORl1grrZ8ZHq3noLhtluE1UYMEfUFv9EHdRU0ebKheiB0+1+1ienZGmJI
	XOY+H+DXPbiNj4SPL4Ks5QOixwVvpgaL8tPWLQN0JYEa2caqFnsjGZLRmo/vLfifYoq/Nr2Redc
	nMP5ZnNyboBhkzxCLz7WRyD/6
X-Received: by 2002:a5d:5947:0:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4ea58d33295mr1010919f8f.2.1797374443694;
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 5/5] arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC
Date: Tue, 15 Dec 2026 22:40:31 +0000
Message-ID: <20261215224031.292008-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144045_610112_8083871E 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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

The eMMC is an HS400 part with its data strobe wired to the SoC, but
the node only allows HS200.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 124692c6914c..27cb34cf1262 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -462,6 +462,7 @@ &sd_emmc_c {
 	cap-mmc-highspeed;
 	mmc-ddr-1_8v;
 	mmc-hs200-1_8v;
+	mmc-hs400-1_8v;
 	max-frequency = <200000000>;
 	disable-wp;
 	non-removable;
-- 
2.56.1


