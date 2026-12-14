Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97244606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRe8T68P;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G0iWWlAv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1bNT+oqSVqyNGwl8fBZPmTfvQBYyM7e//GD6PyC6xYc=; b=wRe8T68Pu5D4aB
	fqFmuDTzCmgNYxIej4g+diL0pfehc1jgxNjEGGWwzYrWYLaewpH/H6QLwDzs7HvQ2LNnfJERkMU4V
	xakNIKflf8icV2ja9JLr4e73SYLzwQwdbcmq+xRQv/ycFthl0SJMres4AGXuz0OGjglaEpvmZe18c
	SKxjG6ZZJ4b0og9zGvx7N7DsNVj3lashuJMK3Ppb3zK/XvmuLJ0ckEOrzIhK6tJ3rnvHXUa2cRiQm
	KFR0JsaLQeYNt1y/a9Hm6vRJCfcMNesvKjiCy7/s8dJl660otc6Bru9H2tMPLsmGHXJa/UcLHCnJ0
	UwcQndE6/bRL1VNCyWZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Ld-00000007NTj-1bxU;
	Mon, 14 Dec 2026 11:36:05 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4LZ-00000007NT9-1HhQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:36:03 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1378792a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797248160; x=1797852960; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bNT+oqSVqyNGwl8fBZPmTfvQBYyM7e//GD6PyC6xYc=;
        b=G0iWWlAvGOHEYOuFmed7BUMoWM0S9eaLBskiGOPANVDeJXTcbWx2SimnL9hF5PFSXU
         DUd+4A1o6I3MIapl2MN8paDsilwrLMB8/dcwJwAo+iA5XwmGQM3vZ6RcvEGqjMIZzHlD
         1XQZlUBHznllE3o7WqBhFYkOyvXpBUeW9bYDst2p36D9EZLgOEh2i6+K5RdGxuA6oLb2
         fSfI7P8iYn16vR254C66V8E6Oedn7RhQWAjz88e2hxi3c6eSAC4gnPeOwYqdmMURFGVO
         w1D40PkfiTXIXTpwdEnrCsydyFPrs8XIr+5Bl0+xJJ+NjgrVfLSsTcS5Ftry5HZOstsh
         U1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248160; x=1797852960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1bNT+oqSVqyNGwl8fBZPmTfvQBYyM7e//GD6PyC6xYc=;
        b=Qr0T90cotb6EcJE9Hrbk/LQDYOqUAW4Rpmmem3YkCvLC/YoxJS85zwYvcgdL/4eqwo
         8OZQ7+JvC8cOPeZaB34kLbqoabMBxrjK+D4grJha3IdCsrFCecyrOkWtfUs/xzGxoIv0
         4r1YB/Ic/5cazTim/G1XaXwUQe6b8fyJ+tNX8uYhIRRpM8pAWZJMDW/GA/gOWXDMwDkj
         ZnWFZzhrwVsvmYbimiVQ8fuot5OADaSemEz2x9UngdW+Is4kdJQRBY4VEHdmtSO/SdXf
         J3BSZ76urGlrDLSqPCM9Nh8ZAscyYr5XqoMl16EfTipZEEvG2Lvt5rLI+dhJaThAQgnn
         Fwdg==
X-Forwarded-Encrypted: i=1; AL+hErHD5+tGbVey5mvhKBlQv2XPc50qjtNwxOcILguURFHPMmf4Yn4Q2qTT3k+v3uuZkxVT6pCrnof+vYR40ILjgE3O@lists.infradead.org
X-Gm-Message-State: AB4q+uGOUbvqai8iUTWZgfnyLN2v/rB5XoIB0hCnbu8IqT9fY4wmaEpZ
	uCZiBdnR6XyvMVpP0BsWlblXTdfJEg0RkitKR+Dx9BXJLc9wg4wsdAcPTjP57VZ9DA==
X-Gm-Gg: AZFdTZcPo0nbscoXHVp+T/no9z2ZCAYoCxgEvelAYA7xMVflIpuHHoF+Pt8ut/I6X8I
	e6gu0S7yLp0K/T4QPlwHaXQCofThqdNp7FyxMEgJMjrBV0l9RMooTbL3rYt9wcNnANYxzDOmfYH
	bE5nJuWJvn2z0RIoHa7FjwWKSxuDck8QOSCxJ5IrTmwXzAbHU5CVl/3CHdSbeklQRMBs9UmMmyh
	cNbUJT2Xb1D5giIDWr4ufohZtJcDCIwTv89urzXTALwiOPo1kSZ2D59CMpxMKlLiq2j5p7SB1/D
	FWuU4rpLdaVG+eicHzPMusOOj8Qd7J51ztIx23b83K0RtrCSec1H9fxwNnRCvzgzE1QhTTKTCtv
	lnm33hzHPZnL9D2RM+YYDu/+1sTzo1dSB8JC2rXcDL4eTRS3fkv/HpZmITvCeq/7Q1JVvuXF5wU
	IX/nBchTQvJMYZ+U9ldGGjIubbUb6x0X1r9tP2CU4LOXsGK1PWqM5f9zlv5Xw8W7+49bHpP1tIW
	dBfutJr1O2v+g/MEaoWQ0OMyVNIZDulEBMICbfq26U4g7x0+ijakQ4ERZ7liIql+Mwqe0yuhtlo
	Dk+SRn9+4DL9lgvnxOU7AYyCsYelVDsmtemhZxRHaQtVDFPfsMjiGSSrRKOb+xNtXdLjzc94TGy
	EOWRXqI9UvlYJw1Pk/oU=
X-Received: by 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr4938672a91.24.1797248160307;
        Mon, 14 Dec 2026 03:36:00 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm18210883a91.8.2026.12.14.03.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:35:59 -0800 (PST)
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
	0x1207@gmail.com,
	fancer.lancer@gmail.com,
	jacob.e.keller@intel.com,
	lorenzo.bianconi@oss.qualcomm.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Mon, 14 Dec 2026 18:35:54 +0700
Message-ID: <20261214113554.1288535-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179724716145.3136.6036174580239834977@kernel.org>
References: <20261210111619.874604-1-jjc@jclark.com> <179724716145.3136.6036174580239834977@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_033601_437358_0798C2E3 
X-CRM114-Status: UNSURE (   9.31  )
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

> [Severity: Medium]
> This handling only runs on the enable path. Can the disable path still
> hit the problem the commit message describes?

Yes, that is a real problem: on these cores, disabling output 1-3 while
PPSEN0 is clear succeeds but leaves the output giving 1 PPS. I can
reproduce this on the DE25-Nano. PPSEN0 is clear after a MAC reset until
an output is started. But it isn't caused by db456d90a4c1: the disable
path has never set PPSEN0 for outputs 1-3. In v2, I will add another
patch to fix this, with its own Fixes tag.

> [Severity: Medium]
> Does this check leave XLGMAC uncovered?

That was deliberate: I don't know how XLGMAC's MAC_PPS_Control behaves,
and the review of db456d90a4c1 only discussed XGMAC. I asked Maxime in
my reply to his review whether XLGMAC should keep sharing this function.
v2 will do what we settle on there.

James

