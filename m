Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C771606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CBc0zCu1;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FoVWr+Yu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uXTQvQU1iZV5owGCOM9nmR7YH8n5GfoBJvLhDOEBjkE=; b=CBc0zCu1jPCuXH
	gbzqedPAuAcvmZMxRvfu0zOpGLAwWeD/4fL/lg2J1smyNnVFv3wgAt3lHH9gy+5EltJ0dgnpR/m9y
	ECSYFNa8cAke7eEz1CcuRKfGcD79i5vUJXiahH0Sd5ylPMg13vBwxS5xJQx+Prs4a68bc1TcxWtyX
	oanE1WXXjxUqwuCHdFNsS9WPq/wm+m7XBTqVexVnmCt79sNjadfJxoWQpISx8k3klNMX6RpUcUPoZ
	0aq7ZTjnBNf9VOoQ6mgcbgghnpuC8X2XRk8lBgElC28RH0jr9K2WVQAKTG+1owcG7F1iFVmhsW19f
	2+EFKJEkcNSY1ZTqZ6eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfELN-000000064ZV-3LNa;
	Sun, 20 Dec 2026 10:40:45 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfELK-000000064Z9-1AWn
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:40:44 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so2613397a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 02:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797763241; x=1798368041; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXTQvQU1iZV5owGCOM9nmR7YH8n5GfoBJvLhDOEBjkE=;
        b=FoVWr+YuJxm4zrNFH2fwpaoQHZFPBaZYzcyFgKlwkK49MEGiT/Im1PnYJl/ap+Bgt4
         tBM+FLLArlUo0/hlSpojp2yahqiyuDKxtSmLGtFM2c2VwAQbMpctT97M27tf81fVQ1A2
         6fJFWwRLApNOSvk2aquAKEx5671fGiXw4auClQDq4tVq2szVPJ/+GB1P8ooUy7HD+AxA
         AVYwHv8QPUbmliEMq9+UshZHwXCXoiBm2sJYCyz0e78kNTmby+2Offw7rzzXwjW0YL+A
         RaT4H5Ki2UughOUmO9R7egEKOeiBgOBrSspg6ENNhX+CwY9S+/vnlmBpvbroqpoRz36A
         Cr0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763241; x=1798368041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXTQvQU1iZV5owGCOM9nmR7YH8n5GfoBJvLhDOEBjkE=;
        b=eMR5VuavRnFbdZFSfbnbVxmuUMLoirgJOUvS2qToE4/90U2HwiTTZPTftMYgy4k32h
         x3K76O+pb5pnrqEDJ1cxkeGvq2rxJvuCJDe3GFEtvgph/p1JlgSEiuMbkxYf3cUWJeD5
         aQr6czlIG3T5UAPzj49mR4XijbqoAS9lq9ZAPJu2PPx+WypLoL6STLboW9qg1tJgnall
         Fpnji39OGLoVxReV6PgoCifsfGycCFs4664M+lh1j9feN1qqFI/bvnQVu3lRc6Xu6bqx
         wZksuWS4uriXhzgIBVHlcZAEWfQNi0mt8aw2mRhkyPHDPzXq32LdMtUrC4xTZo+QjjZc
         af3w==
X-Forwarded-Encrypted: i=1; AL+hErHySMfuYJrYWpY5tUDlF+OOt29MRqeyIwhdUk3XsEANjOYVKSKtHFw/DQraEcgVn+8ELHEimr9MD/Qyd/Z5OKpr@lists.infradead.org
X-Gm-Message-State: AB4q+uEptAqETtmpX7I3lTP1Fu3D1OX3cKtip0G1Yb3tBflzjyG5kZIN
	sFl1KmTuax8uMyAQn26ZndpzN1CLf48I5aGPCDY7nJblilgxU/OZAJb7hV7MVR4g0A==
X-Gm-Gg: AZFdTZf6nzX+5R/PE7j4soLTQEqYupDn8J/nJQrXqUS9/NBfU6Z0Yzo96A292pCv8vG
	MmhA5UqxZ9IwvsaH1LNOi25DowQF7E1VKhT9kNESLvsmsrZa5IxTv3imC9pql6zu6VT87B+dXud
	4JU9ahA/quICVxJWfzj/IunuTU0LLN+J8235dupvERfWaA+bVRJd0FSzLWmjtGaSC4ZHB9g4aeC
	Yjl7kDS1BSNEsWPTwKdhwkzk7TMZKBG6dDReja8/koy2QXdcQbcHBW9SmTmXgJ1DF9lz2Cg2eos
	ky3pNzGfwN70rGeolzXsWrV9xFMJEWRQOLBe3AE0lgqRt4vYPEupZr7K3nyzRnDasmCJwPd8Pyb
	ioLIBigKRX7d0r69uDW1TJClbZLlx1qP82PJm8qAafeJ7d34+9eCCIxjjrpajOLl37cwd5ICGhk
	YKL7fFOL4M3nlogM8wVQRqOyXyQVK6niup0Q9jImlEjckozJO7XviVG95qkZC4i8+cRXPUDtqGR
	nRwTVCkOk1DBTTdCp91gByCwm8JHJioM0ho7ROyVIpaeUO7XQldkZHv9LvsZVGKNbW1GMpp89or
	3tH6wWZSUJtn3P8mBH8VJ3KbR/LwOPssVRD+mrXvSZW0Af1u56v4hpmHHddTukZSOLKcPE0+nWY
	2jdV7DdJnH3m05WumCw0i+oVcPRVRYtm0MqHasQ7wnjZbgYe+r1oCFrItbSw=
X-Received: by 2002:a05:6a20:eec8:20b0:411:1fb3:5c7a with SMTP id adf61e73a8af0-42cd2a6c542mr2266360637.65.1797763240957;
        Sun, 20 Dec 2026 02:40:40 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a28bsm3090133a12.7.2026.12.20.02.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:40:40 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Ahmad Byagowi <ahmadexp@gmail.com>
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Sun, 20 Dec 2026 17:40:34 +0700
Message-ID: <20261220104034.2151799-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220015822.1754064-1-jjc@jclark.com>
References: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com> <179772744651.3147.18070904436086263491@kernel.org> <20261220015822.1754064-1-jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_024042_366210_59EC1CDE 
X-CRM114-Status: UNSURE (   6.84  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [...] The close path is existing code shared by both cores, so
> I think it is better fixed in a separate patch.

Ahmad Byagowi's patch "ptp: shut down enabled unassigned EXTTS channels
on unregister" already fixes this in the PTP core:

https://lore.kernel.org/netdev/timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com/

With it, close disables the channel via stmmac_enable(), clearing the
PTP_ACR channel, STMMAC_FLAG_EXT_SNAPSHOT_EN and XGMAC_TSIE. I tested it
on Agilex 5 with this series and it fixes the -EBUSY on
PTP_SYS_OFFSET_PRECISE after ifdown/ifup with a channel enabled.

James

