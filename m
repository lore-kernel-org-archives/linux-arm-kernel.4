Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20306606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZHpydxtO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEqHMFaU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=; b=ZHpydxtOpOCVaL
	FBePe9Z6Iyp47egJnipMdWr6ueX3p+i+8oPuDx+lU2p2KM8enh3Q0eLVv3w4Ndy99fvsxBQB6aXnV
	BFudEGCXhTduKy93DCF3Dq7O0pzZAmmVDwGbKcmO9dV/96IfiKJyAsUHNO3q/t8dr3nBhrRfTle9v
	gj8dE5/FhKMgtb03qOCMnrBRz06dGln8gb9Jgr0bS8jhHiA9Yb24fVl+HToSjfGXvZ5RXsody4nXu
	WUvnVQ1Do708vDLHy0J24FG5ehSIBXxBLzFHD1lNIcPWbSVNs5oU4X96uCeji+K1gtTQFc4QtUJN6
	9cZP0N9eYVaSJc7RUPuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajmf-00000007tpx-0Wn9;
	Tue, 08 Dec 2026 01:14:21 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajmb-00000007tpd-4Akj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:14:19 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-91ebf4cd218so36983376d6.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692456; x=1797297256; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
        b=kEqHMFaUVg6Ykr284OEmOvZodtrKAxQQamqm37xsDE05XhOlPWLTxYfnkw36xG1JFA
         k+bpuMp9TayQVQn9/X3Ny9rYqWx16dW7KRZOLiuDkpra+4vGrCRjETRtf+wzleX+Va6M
         EZubypzOGwhSui1THIIY2aD6UemnnlHYRkAF0ZNHmQ3U93FCVOOjjuPf6BqsPe0yiKhp
         qrIiw8deLB1VzVc4yT1dLF3mbwLfqfONamIEvwXyms3NOCjWD2Rgm7CIu9HoLSvqGU8j
         mLV4tUAQ2LFtdqlqQEJ3ncZ/9IKrWKofk+4i0Z/034MJ3mKEFRGWkMfpxcHqj3NtOKub
         WVbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692456; x=1797297256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrMgQGIEAHWc4RHiYidRBUedFbxExELpnsNPPQHEbxk=;
        b=In/dUzjngp/JajEGpEJ5Nx8Sy6kYszY4M0VHZHFh+9PhohtdLrVwtIheGhxYEdQBZu
         PViK2e6WQQwbQ+LP/5YKcmYTxOHRf1q9oV6XsdifaP3kSkGGErlpenLBrLJpy/56gZmc
         9kzygEURpkPZCf3Sf1/C1LCVHNwM88/wL2G32yWdt+BwaqBOs0sYBOKCbnUb3rOPyuII
         Jb4TdwvpQP8q+iSySZazZXbiLw1j9th81psGWW2Nq7UPqFoqMFEAJzFIv+mxnhyUG6vY
         FNRoX0eyD7qIt74e6X+0brzkE1p0caKceRqrFnkQe9EOwiYFf43nNk1UlhRXVYrGhp4K
         9dhw==
X-Forwarded-Encrypted: i=1; AL+hErENyX6D+7tp3rLoeSuv6J93HTB24EngKa3i8JQF+XP8gmL3+VKd/oM6Ic8KKpGmqpvhPn+mudWVaT5A/NwL/prO@lists.infradead.org
X-Gm-Message-State: AB4q+uGtJe+Wq7bbnz/pY4libBwu+23Y8wpkGs0/pnB62drnL26q/zsJ
	eBx9dslzFiB3y+tem8zeKURdp7tTYJOW22nipJKgQsDq+wFCKtPCKJLw
X-Gm-Gg: AZFdTZcozKTanCTBFM9rjjO/Oj6y3sAAdYreV25anaaxNbDdXTXdsVZaa3Q1m2xFtB+
	YfRZNsS9AT4mhVECQkW04dJSLcWzB43dDfdWH+GPUm5l6q+H4j3O4Vgxew44GxVZHaMTtC2Tv/J
	MxMvwk2B+4inqy4mDAOiojvoQk3Y1Ew0FB7clcLavdr9+0/RlrPJ9QqGJ8zZpP1OUatUyJ6nGNf
	03zyUPr6/58PoPlINJ1XucWJP+dAAUK5bpMl/g+c73nXDP/ANVYbV3Z+F0GRsxnUENoarureH0L
	t52EsaYP9PO9/TU1vxEW1Y1oRZklspXagINU0uW3F6epdLYxeLZeK+s/OhFpOYgNyW75YIkiEpO
	HFxjJRa4OH+D+KZb889pGxDPYaFREwgMew/JEQW4x3DkNPHxWSst/0vqCZ+lw2oVFnojgHS0Ot0
	yMozOqFmLi7qmM3wzD0WocGerMJIzTy7qPINViM/xfyCaF3wRUwFnhNWW5mTLrD60v8QZWxhbIC
	0aYYZesJ3jLpBzY5IrYZ2PpWBa7Wd1fwplD6eP/brNNEGAoJ9JG1K3KhisKOOPIYTPZnl9W0LF2
	q8+Ms0hlFnty7Uj3NvCm8PMFmOB+rhxtymKiBouVxqStMhonGYKOQM8odYC+FRlY7uW3bx2tZ+6
	OLA1HmNqva1HaIJVAj3y+gZoaluJS7nIWAuoenYjY0StyWKUC/FRPDcD+nThJ3M7WplqIDYHevt
	ojTz+QelQNf27JpsICCQFfwpRC05mcfZDPtcsCIhrlYknWu2Ak4GxwxHweyOQ1ERMMg8Yrrt9E3
	NVFI1PCsGEsVHHwb07KkOtAzUQFNTUJujr8NWgH4e8Yvw==
X-Received: by 2002:a05:6214:458b:b0:921:d305:6408 with SMTP id 6a1803df08f44-921e244b8c3mr189346106d6.12.1796692455691;
        Mon, 07 Dec 2026 17:14:15 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:7d5a:9547:311f:f4a3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05934e1sm104626686d6.24.2026.12.07.17.14.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 17:14:15 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox driver in
Date: Mon,  7 Dec 2026 20:14:13 -0500
Message-ID: <20261208011413.3515-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
References: <20261204173950.21188-1-jesse.casco@gmail.com> <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_171418_039932_25EF24AF 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 04:18, Krzysztof Kozlowski wrote:
> defconfig does not fix the issue, because any user or any distro will
> set it to module and experience the same. The drivers should be simply
> fixed or made non-modules.

Fair point. What I see on the A16 is that once cpuidle is running,
SCMI Performance replies no longer raise the mailbox interrupt, while
Base protocol replies still do. Whether that's the CPUCP firmware, only
Qualcomm can say.

Until then, would making QCOM_CPUCP_MBOX bool be acceptable? Its only
in-tree consumers are SCMI nodes that carry only the performance
protocol. If not, I'll drop this patch.

Jesse

