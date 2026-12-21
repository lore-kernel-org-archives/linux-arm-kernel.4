Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304E1606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ih3cI0nq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beBGf3es
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=; b=ih3cI0nqs4e+Uv
	izbBj1v1Ts89MRX/oRftToywdHNnCVFGjBTv8wVbGNVl2QnaqMjYL4jUcRNupg/YMTJfbH3BlhUzn
	dVVsBNuHuOA26idNgWCab+q8imiENYRZXZ2fh5LIUey1pJV7rPQGs+R+XnPqkLIQEOA3LidkT9pZd
	2Qs0TOKNWKRBsf1A07VhWVXx//YHmKWXx41s/zuXxUjU67Lfg78X8nEP6dYGa1124JzTkUikkJ0ig
	GC8Ddh92294GgeWToLNpKGC3ntcRp+FvcRguofT1atN2udsICKWXpR1cYPs0t5eOr2xov1XQhLfV3
	2GbJc8DY6VzNppto0bsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhN-00000008B1B-46Gs;
	Mon, 21 Dec 2026 13:45:09 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdh1-00000008AhY-0W9m
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:50 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-3869f03af6aso159217eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860686; x=1798465486; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=beBGf3es6IV2gIBkjqe2tLrJNCq59/KRBeUPeC0fRccr2t8RLSmUCj+b/yn6dEcH09
         nxIjgn4sqq6+455buHa61t38CwBaqBPdk0eJ6r3clmwJLBT+EXyAWlsvA5R7k6g6sQvx
         e4KiNnBYLgEOueRYIkUhMjlsH1YrmDxKKECsKjyaccnEwS4m39T5ZK2fClNvmfMogZvw
         fKAsO6HM/YNPAYoCB1wJQvZENkte5aGhGvLai6UmGZvSw8KHExMuGGgK6SIksRt50RmG
         ZG9Q3yYfeWY3NQ4hH2Hka2J6s9sZlaZfjo02HdfUk8Hp3R1VljouVI+fqXm7noe1jHI2
         SZ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860686; x=1798465486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=rZxHpb728ar3JmHGU6wlsz20k/DeG2eJ0RaJdVVICs/u/9IDjVNyQLt39LKR0g16vL
         SndMOsCuE4KhJ+Gfv0dYAjE7QDclhMgckvmjp4g0hYg03KfkMNsc1sTXSrjJhHDjh/EF
         TRXo2qtreu8fO0dt6YMeTSWR/vwrudZ8qb6V4HhKNaZDodksZknpA0OPfgxYmP5xszb9
         h9uvjQFn0v2VU9GtpbYoVw6ZP5ip3l1S8wf0MX5KSxvVRN42cBQGrrLz7kBuNCArM8B/
         yqnGWV36Im8la8u2PRUuXBXz5K9hoC//YlFWwEmq/biPCHn8BKqilPCK7os/6KKxqC2C
         Njgg==
X-Forwarded-Encrypted: i=1; AL+hErHnv/3lhwdKYOChgaNKFAK6/EMlNz7EOmf+yAkFJtWvI0qHCuGHyel39jubkEPq3Hpn1KYsK6tiMbPwoE8W5HhD@lists.infradead.org
X-Gm-Message-State: AB4q+uGRGMd3o/tSS02G7xFm2kbutsYMKjjKBBPmKVUDGvad8HH+aTgY
	Wir7Ug2wQ0qFdEdpH6yS3YvhknUBVoo16/Mv06aXGjRX0ESaS27s3ugD
X-Gm-Gg: AZFdTZd1SRYM2jIkV7L61Hn8YwgL/9W0bDyvlgKfZgI5EutXwiE55zqakA0pt/v9Nna
	hvCpwddV++YcTfHg3hBMoTmywGmMad+UUAu2tdMT+VMRwhIX3Z1ESvaOiR4qMmaDWq5cw3Ugbdr
	fkUhOtZzGNt7Pe6Jn6PLci+2bvDk5XHQol5u8/7cc97PlZqcJAZ5baQ4NT6Bp3TTm2ijrz7oZLm
	PhekHDjrAy+dc87DYMoO7/fQQIzOO0GKVJpt7sTylL+3+fejPANhQoPzGRZKosLa4AtNxYuE6jH
	BwdUDYJjKXzOfUa4lp6Fzc1zeLz8OoX9UugydN6ESLv5aZo+pqemzY3M01gLYXvR7oBM1NQCOj4
	N3LK6p4pGLPQq8FON2NmmDqyq+eEiQqDM3jUAQkiF9tcEan9bJMibAIhOu32ZvvfDgB+VVAWSP3
	I5eOVkZWgOAXpq+DrZe+0sHbNSUvSxkLI1RDEHN+ojbRKO6PKZNuT/IoT5/mb+z28NJkD+Otol9
	13bS8Kxmg2LB2JrO1afG2bVHuEtYy8Ryw08kvIvRcXSfsBlLPcLheB4DEExVHFZbYDVtasD9VED
	UuVWOVrbBk2wag1s9l1EK0IhXAvP16Fl/wYf4cFlJmoRkBdc/9Jjz0EhDsvBYZU=
X-Received: by 2002:a05:693c:2397:10b0:38a:bc08:b9fd with SMTP id 5a478bee46e88-38ad4ac6d65mr20331eec.10.1797860686112;
        Mon, 21 Dec 2026 05:44:46 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:45 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 06/18] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Mon, 21 Dec 2026 22:43:50 +0900
Message-ID: <20261221134402.3672780-7-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054447_162702_2E6E3E85 
X-CRM114-Status: GOOD (  12.39  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.1


