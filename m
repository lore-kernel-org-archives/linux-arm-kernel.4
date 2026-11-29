Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77467606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 20:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yOrtlnL5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnynWFEf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8zxzFtkk9VDGLfGZnzirANJNBwq+fRWfQc7N+NDt4Wg=; b=yOrtlnL5DGl8IYW2D29i6ZTiqh
	UT6ErRs3tvXjdakciElEm5EJHDX0Qj5G4G++TEvoz4sOdeD+O9s8gei3yliufArQeVBLXbMnXFMjq
	pqmn7+vRa84oGQavBupJN0v/poTyLlCNvp6R4mnVMHp0PGvi1KWVnVAJT5KUY27A8dgDRePGycqtD
	Ku32K0UxmK6cEpCs9oUUDGaBl5W4UkWqfGC4+OHtHLvePlXAUKcU7CFlAtcL90+YV7RLWWMUVdtal
	wb+s3cEX56BkUanwS3ekMipzVNxV9GBmtEV5tMtbzeGDZaXeEroDFXVcgLRrvjNBTyA6+09ilcPlp
	LaxKDSVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkal-00000002O5B-2PdH;
	Sun, 29 Nov 2026 19:29:43 +0000
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkac-00000002O2c-3zKq
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:29:39 +0000
Received: by mail-lf1-x135.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso8309016e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980573; x=1796585373; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zxzFtkk9VDGLfGZnzirANJNBwq+fRWfQc7N+NDt4Wg=;
        b=wnynWFEfz37+wT3LZ2TZ+j63xle4sCXFdTnNy/l8yF+u5SE09/kcI48cBzAfcs+Wfd
         WsddTOmiUeSd4UZcaTY4IKIzkQFwGzH/wWCXbIs3ub8ZqZ0LXGHt3inXb42+QmcTFzh3
         jwoQiyFCg0rb+p/eNl0TQVnDp4SXA78d1B4f5WxdTlMjrCPQNuWhehT7IZD4T4GlDboe
         mXGt2tqmwzH9WLzzl/I8IjWTlIf15toLG0IhlapIz9vZjzQ5dWohYRmslk5s1f8YTXlh
         1p8RoYBpYWfJabZJ7limM4nLaBmxTAWupvvdA1PyAXKK4If6wWJZHUIupopO5k8bvVH2
         gbcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980573; x=1796585373;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zxzFtkk9VDGLfGZnzirANJNBwq+fRWfQc7N+NDt4Wg=;
        b=1QpfpXPiKI9OuB7A6mm90Kb30L8wWfThIzKfRLQ5/eGNKnXn2Gn7c0nFfjznxNEj9v
         GD34upFEze2MUmBLxgWjcxL9aJhjfbwi7Attye1sZJ22U9xeFtbz8aXbmPwEk0YU7/aY
         6q1TmTrYRmMhIDV6g8iR22ZZ5ZgE8Cygdjku7Oy6vWIAi7Hxxp0VIXCHPgItHZF8xki+
         gsYDo7sRloVVWFjx5RWS1oNoPPkmFhXykzCjeM3d6qub6x6hgNBvRb7inobeWjlE7O21
         cKC4LyQoYugkC5PsaNQTaLQwNJO1pzk0fjn9vhIqxYOSCWQunn1k9W+WuRMf2wCGYLPs
         TSIw==
X-Forwarded-Encrypted: i=1; AL+hErFh/AmILqc8u2RoGQDwlBmhGfsT4XJiUKy4YuSvSh0G+xyblyiFhVYnaduvoD8/tNU6tiNwuHNU4IWxN51O/GIr@lists.infradead.org
X-Gm-Message-State: APuU4Z+k9U8p+vlEAO1UqvkS+cbD1SlxcPEcyxXvAeP3hfLigQNFKsu0
	NNqqjp8RPZAztWAfq+EAF+YqBUE/b/0BnAwrCgewOt/WFQSCyoNougWg
X-Gm-Gg: AZFdTZdqREiaM/ng4pc7lRVvbDdU/ixA7u6Y9EDuk18CxjInB/ktHCIeTIcDRPmyhct
	DVtTc1ytYfk+wGQIHQVw3PfXmyXeYWwTZtTM9fN4T68excKeliXdNd3QA+OmgmoQKnoz1KU0VRH
	Vrel3E57oP0PpyCcsE6Rzr/eEVAcKcnAqLyjSOajKYF82hd1JnA8a8URJ50MvBVYStuMdgrN7pV
	IulQvpqWFSBQHWxvYnKGe/DZS5Umb7ieJSfybWwMewBRGRvhJTXvBiDpVMGDprzQkWWW5ffhKh9
	j66zqNT6s1OdGAPf95mxOj25u0afw+tA+Fl/0YNRlFHRBcMcF/BrIFfFnJQVAhmzkxmUCddDjlX
	OyPajShmZpz3r4sOMRErbGtDHpJbF7MMZN38K9HP3HDsI1DBz3cvdokZUVThn39tZdt7J8MAaZc
	elv2/5igQHgJ9qSB/KHubhxNYfP6E2V/NCfnoueRSGTaLgrI2B92VbjBn9weVglv2fbcuhFWfeW
	fCS7pjBFLdqDgvmeCmlOpOu7PEwK+BLmPkFxrNn3Do0v9M1I03zZhVHPMMSbRsLjGqYLWDXNlRM
	0R6SQv9pF6TpMnz4qSrQsz5E/wkBhg==
X-Received: by 2002:a05:6512:23a9:b0:5c1:57bf:e7f7 with SMTP id 2adb3069b0e04-5c1bc716f8bmr9998097e87.1.1795980572541;
        Sun, 29 Nov 2026 11:29:32 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:32 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Michal Simek <michal.simek@amd.com>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: zynq: Check CPU_2X gate registration before enabling it
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033627.2.16472253499057832801.pattern-ext-064.6@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_112935_002889_7E000A7B 
X-CRM114-Status: GOOD (  12.91  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During early Zynq boot, of_clk_init() invokes zynq_clk_setup() for the
enabled xlnx,ps7-clkc node. If CPU_2X gate registration fails, for
example on allocation failure, clk_register_gate() returns an error
pointer. clk_prepare_enable() passes it to clk_prepare(), which
dereferences it before the driver's registration check can report the
failure.

Check the CPU_2X registration result before enabling the gate. Keep
the early enable for a valid gate and let the existing registration
check report a failed gate before the clock provider is published.

Static control-flow review, an
ARM multi_v7_defconfig build of drivers/clk/zynq/, git diff --check,
and checkpatch.pl passed. Runtime and hardware reproduction were not
performed.

Fixes: 3dccfecdb867 ("clk: zynq: Force CPU_2X clock to be ungated")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/zynq/clkc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/zynq/clkc.c b/drivers/clk/zynq/clkc.c
index 777187744f4e5..2464abb2dc831 100644
--- a/drivers/clk/zynq/clkc.c
+++ b/drivers/clk/zynq/clkc.c
@@ -305,7 +305,8 @@ static void __init zynq_clk_setup(struct device_node *np)
 	clks[cpu_2x] = clk_register_gate(NULL, clk_output_name[cpu_2x],
 			"cpu_2x_div", CLK_IGNORE_UNUSED, SLCR_ARM_CLK_CTRL,
 			26, 0, &armclk_lock);
-	clk_prepare_enable(clks[cpu_2x]);
+	if (!IS_ERR(clks[cpu_2x]))
+		clk_prepare_enable(clks[cpu_2x]);
 
 	clk_register_fixed_factor(NULL, "cpu_1x_div", "cpu_div", 0, 1,
 			4 + 2 * tmp);
-- 
2.34.1

