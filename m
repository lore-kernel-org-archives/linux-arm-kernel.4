Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECEE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FElEUMmS;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BHD1xoAM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=; b=FElEUMmSXPMFP4
	KcHkQPG7nFPzjnK4Js8YBYqPBLSx90k1aCLZCFPkL1z/Eau2beNkezFHq94m/FCz1zVPIZ5cYQNPi
	gffs9kfgtcH/q0oM8sKvAfZFLvviQUUd9rAlA50hWH+lFteyChCIZqkc179kwMj/UcAHh1nS/gerJ
	r7Jg0iShq7+FK+iNW1x82xxXguJzVKrK2WqVf00CLgDq+yiQa31AfIMdN1EHoJrthjxCius06P3u0
	gw5io4nImkiJ0ItM5wDPC07fQEWasCQzwY4IzOcM3p9TLA244I6VlQvtfbPToJiGW21egzI9WS7pR
	5J2DfzKbbvXcJRHvFedA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXbz-0000000426u-3kmL;
	Tue, 29 Dec 2026 13:51:35 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXbu-0000000426K-1s5u
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:51:31 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7610370eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552290; x=1799157090; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=BHD1xoAMLVHXNka6NMNlufbKMgCllr9r9VJaEE+SxkvkhJ/bLw6BNsY/xJJbh/Sdim
         LHEMXjANrWycCf3iJeDV0PSDhZUgSnht6gKPjpC7bQOOcNnhrA9Mt6dHYEZeGvXfxEQH
         l8ReHSEie5FtoJ9sBCG/osiOnDAKDUG0dPHxRaE6FOILGhJsz3mbV33IOYMJpC3vJ/M4
         um/TouFFOkNnetiniEoN3j0apgzr1RcIp8xesFz792QooaOdWQxK5uJ/iftgKmbi/GkG
         ny0qQ+nqVQwiAFHMFnPkLNEzDezOnjOiTZhNIXEBoaIGSzTJKvec7Cova5C4xw1Bwb7X
         YHQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552290; x=1799157090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=Kb7LZ6wgxbC0G4UCNjK6/gXLjITeFlddh3s8VJ3IeXSftrCVGRVFWhHxjS2ycKWjsk
         oIxAGFbn9qEFBzuJkm8J4M7sltMDlFpqh3Ak02bt7ystiiNS5jgvz18vLhjkze8P1lsO
         cv9UWZH0O7mg7CAMyL/XWyOANPvR83Xbfl2DYqa/lf0k+ZspoB+LqBXvGLyuufvpAaQi
         4y1+gYeZSbya8Cbr9WO4fCEIGAWhi+/BfrULGxF+oDqVwWW60BWQEU0EnwtXqkoxrElh
         Ptl6Kxs4ON+AExlRCZ+UG87qz5cKDAcrviMoE9sF+9w9t+vrIb2eNldetto9FLHiLFCv
         ZcWA==
X-Forwarded-Encrypted: i=1; AL+hErEwSs6ZDMjRQlqDeym0ut1fyvaamepRENBpy2Cv/+vfQAVOjD/IQiPWg5hsqDniN51blZsTmuqWLtq+rr65DX9F@lists.infradead.org
X-Gm-Message-State: AB4q+uHW1n5tSNyAKxkyfCSdkHBuujlzmJgy0EFjUxG7RHyubEG+vc8X
	/YsXNaJdMCIvd/Yp3fZnGlR0+zXMcWKXV7JE6BfHR3FLRwkTmm/XrNe5N6Gj3x1SoMc=
X-Gm-Gg: AZFdTZcvsB+p7PcoerYXzIcQ4tlGq51IU6CrLHLPeklgMkPqB5Wt0LjtVUJKXbQ9wiF
	JpvNcUEKRIDutRkqRcP5J5kYYZntCsRAsgB9qHZxY+pn2CyIEqR7eFw+JN1XP+c7W0lQcyZE2vW
	Z40gYbTF5ViIRwN5AsfVfggf9rHJZbhDyJlr9dwUgupp74t+N9updzlg9CvbaZyMUhPEy0vdUcs
	Zn6ZJfrEbnReyKLdsQ0Erh+VrgFjEmj0mWO7pMh0pipTLorPRKgN7hc/9Aorj1sROTKqGPP2VrU
	gdr2ZIyHXdDMZnInB8NDNIJpgrqTH/Uyy7DC/c4bibOzFBIAe8cWxCeSLI01uSiZO8ZLbvGPL/k
	/94CFAMGzf/ntEHAdNUqkLbLIif5hks4taRLtjauMhTOvalUWTUMzpVQtM+w7YdUMVtnjYuUk/Z
	IYwciQBuEk/CSuZDqkn9qNQyPt9qpDAjGEYVFtbVX54wMJOsGz6c+wsOs92wCbWpBANO+yPVmaF
	Qyuujv9nzIEC6skng/Eh5/k+BbihV/zUImNK7cTTp3RtVGhwhSVpfnDY0yUf4ZOQP43xCwoOkAI
	CBt9mOJnIiA84Aqmr/sjHXYCGJ9SN9oN4mBm2Xl9NOSYBhyiYTe937by6xqrGf+5HMhFweH36QI
	E4Aib
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr35145576eec.30.1798552289867;
        Tue, 29 Dec 2026 05:51:29 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:29 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Tue, 29 Dec 2026 15:51:02 +0200
Message-ID: <20261229135107.209293-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055130_689870_943D1C21 
X-CRM114-Status: UNSURE (   9.32  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the vendor prefix for Tibbo Technology, the LTPP3G2 board manufacturer.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..b9796eb2013c 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1778,6 +1778,8 @@ patternProperties:
     description: Texas Instruments
   "^tianma,.*":
     description: Tianma Micro-electronics Co., Ltd.
+  "^tibbo,.*":
+    description: Tibbo Technology Inc.
   "^tlm,.*":
     description: Trusted Logic Mobility
   "^tmt,.*":
-- 
2.53.0


