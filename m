Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB52606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n/L0VBL8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElTNcpq3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j4U3NlZvTN7DaiubpHYr3lXcTgVBiYHGzkIAg3vXqdk=; b=n/L0VBL8NUrIZP
	gpReJEcfKd02Zn+zfISqHGEzgjVn9iGYKQM+4d3X9wmYxkOU3TMwVmjLXb13qTOYUccfToL7d7Vny
	6CST+zPPezpbdAixgMV64m/DhniNHcjm/nqzbcMSfoY5AL01+QOln1mC4p5khxmOlmKmuRvOScg0a
	/GYXo3nUGh6PT1Ts97iVl8sVm6pDf5NaA/22+J3YVTp1a8iiStilDPGndHUFM64wGHUK7llGDJnGc
	7vqHYVg1GatZtfzqnj4Zczu2f0MpQJyBpwes9s+oaL82vv2Aag3Yi+/eyKlg1pyMGSI+E6XVfM4b8
	nNTlbEbmHNl6NiqDLBKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2a-00000004Va0-2gHs;
	Mon, 07 Dec 2026 03:05:24 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2Y-00000004VYP-13Zd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:05:23 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so1148481a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612721; x=1797217521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4U3NlZvTN7DaiubpHYr3lXcTgVBiYHGzkIAg3vXqdk=;
        b=ElTNcpq3zHE0bicMkHpsFCFtaNXP/7CfwZIGgxtyKkr13fksHQ3eHPtG+rSTWQJ/mi
         EnEl8UicUSJFqVoiJX8HSXZWqOTU2RSMb1XT8JrwlgdFcWAwcUdR8yQKUy9cIPr6lTmg
         VSfPs1OZQmNq0Q+UAuUfZvBtxOlOZVGEP5DqAyesLsqWTMkYJv1cGWs/xRzHjkonXXym
         wJtK+f9E9xPYwz8xV7hI/mwxLfAg9/W2AhMhM2FWAs2AeY4uf3+mcr7eq2YvAh43aVg5
         8amXSAzWrd34H4QVEDiZWRt3AL1un+amngamnnOVpb1sL3XKptpGYrEax1qSosY7uyI2
         VmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612721; x=1797217521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4U3NlZvTN7DaiubpHYr3lXcTgVBiYHGzkIAg3vXqdk=;
        b=hYGP+8LkkprvfOShFW9OEGNKnUfWjAJyL+5WKAOJxqX+sUpf/ntHs5mGG5Whb1L/8u
         fOzBGjDcuvIG0R8EMWzBRmFeKjgEsxStyLu0ouLif3AibWieoZAsOIe6/21LA+H1hcIL
         isiTPTU9+83UER4nu4sEOykqhQpjJNKEUZ4Ey0algInQbJ1bZ20uuj76lard/GnXo9Jq
         ZgTQBDr5EQg3FSm654kqKVJN5C1vDyk+7As5Y4WjNWvYCVEaNJwpGdAH1zk0mJh0xCQj
         otu0UMId9nFzQEQPxHraJz53G+aT7Rc+1Fxs1rsJWyj+cmVuZC1HS/dqIzVqcLD+rNXP
         21pQ==
X-Forwarded-Encrypted: i=1; AL+hErEg+l21xmp5MJ3KYUbryNRP00QzEWAAcyDtTINvIPi8s4Nq0pXgCper8WF3J3sni9flRfsiIQ3gXq07ByH6ueFh@lists.infradead.org
X-Gm-Message-State: AB4q+uF62yuci2/gzzEsvl38WkKGX2sLwToD+mLYqNca/KZDyR4MjpIP
	1pwmjHsdBJYPZOKtcwfrP+OcgJQWmi5qp2STIhAh3Z7ZUSkB5ZQXI07b
X-Gm-Gg: AZFdTZeb1mbbjDhbqh3SfPhoUQmUX8wI5yb9UjYeLObj/whN7MOmARWk0Td/6hslwnt
	4rAtmF1ODwzywIsNG00aCu7YWyqmRrvloKsdDvXi6//PzbRGdTf0ctulogGDRo59S2IDP61kMtN
	Iyo1TZgi455mvxjxj7g8cNeZYpy8C8e/8Muptn2+O1dhrrNMIoJhyuZN5chXRetl2TGWfbXVDBQ
	d/yaCSnH47haYKvtZPDXhZGuRLDc5ZAy+w4WlLpsFVIJZjouDtjt0gTLcuJgiskZxi/OM6BjyO2
	bmbTtt5tpFLaexL0Oy6gNb+817jJJp96MleDM9s9MHzxRdCJkaxxkEEpVP7LICyy5VxqgbCa8gk
	+51NIsQkGhIP1HGjzov+UlELUewpbHofjRoSN0XH6RhRP2asbUSjxjMTFc7udK54NgSQzBqsEXM
	K92pzpPKUqX95vJQvnjkbZjejilYRdxYp0O4skj0HjjmrcdRnVrAc5ON47WbvYLm77WZFyYZcL3
	qSGKQSW/Y6Epb4/ispkWyMP5ECNbRaLM5AE7l2rjopbKSDAZ7XWda8mCuA+9j2TwMC20Efvpq5T
	tuK0UjrFIBh3y2CBXhtzwrwP+CN1JoJ6wllc7Eutu0n8FSq1/jIXGHgnBV120uZ6pfgFMcAu97F
	MYJiWdpSrqFm5ODVcCTnaSC6V8R3JnCsW3iKF75LAxxvKDXpihCzJTpAeomMC+EKSpr7080QKL8
	0qxVEJ8yFA0wRsBEV/sBQ=
X-Received: by 2002:a17:90b:5483:b0:3b3:c2bf:de33 with SMTP id 98e67ed59e1d1-3b5e06bb84amr8049670a91.40.1796612720708;
        Sun, 06 Dec 2026 19:05:20 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm14463375a91.8.2026.12.06.19.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:20 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 4/7] bpf, x86: Use return thunk for ITS only where it's needed
Date: Mon,  7 Dec 2026 03:04:51 +0000
Message-ID: <20261207030454.1522917-5-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190522_298284_A16CB317 
X-CRM114-Status: GOOD (  14.77  )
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

From: Alexei Starovoitov <ast@kernel.org>

The ITS mitigation needs the return thunk only when 'ret' is in the lower
half of a cache line. JIT emits the jump to the thunk for every return.

Ask cpu_wants_rethunk_at(), as ftrace and static calls do. Pad plain 'ret'
with int3 to the size of the jump. Otherwise the size of the code would
depend on its address and JIT would not converge.

24 nested calls take 47 ns instead of 100 ns on Icelake.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/x86/net/bpf_jit_comp.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index d990abbc77be..3c492c055f80 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -796,8 +796,11 @@ static void emit_return(u8 **pprog, u8 *ip)
 {
 	u8 *prog = *pprog;
 
-	if (cpu_wants_rethunk()) {
+	if (cpu_wants_rethunk_at(ip)) {
 		emit_jump(&prog, x86_return_thunk, ip);
+	} else if (cpu_wants_rethunk()) {
+		/* The size must not depend on the address */
+		EMIT1_off32(0xC3, 0xCCCCCCCC);	/* ret; int3 */
 	} else {
 		EMIT1(0xC3);		/* ret */
 		if (IS_ENABLED(CONFIG_MITIGATION_SLS))

