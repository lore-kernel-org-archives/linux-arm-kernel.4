Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983A0606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rydO+wRU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgjHuJH8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=; b=rydO+wRU0k43cD
	2+0HA2ez6Bpgt45rm5DPFHirCBO33E50DRincAwq+vovrJLbTg3pa8USh2bkn3ErWezPOpRftQ705
	GQ9lJ0xX8rHhHCltVEapsfKxZNrf8QNXMKZUbTEXpvMdT9g7EhLX2kqYZ7E01Cn9dRyH10c9fnxsT
	3AKTIzJyFDfk7Gi/IuSPwcmzBnZFTD4+QVn0QIDOvW2sXp/QZQIOrDJgAbhGP6MfJNl8G0ZpSv9Lb
	Un5/DEUSFuzVBsc2WJ7a5ay9f9MlUu/kzGBBgvttg9n3Td9+PdeBQhMhjhYkKgQ4c95E3BuZeHnh6
	M5O9LXLZyuY6t16nsqeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYU-00000003owM-1JQZ;
	Sun, 06 Dec 2026 16:57:42 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYS-00000003ovc-0Jqs
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:57:41 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so2001019f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576258; x=1797181058; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=CgjHuJH8I0vvbyLebp+etsBR3TVDQeWp0nUoVV1mvQXJ5YwYo6OJ/Elf9+vSLlTo4h
         jfHsBLKajzIxIwp25ZLt9+Dy62Rai2ELN/ODZV1LWwAiL6aDlwbYJbnjyM3CYLSwq9xQ
         aPZYqkx+YixGwAFBecjrWcGsOtNNyqwwrwv+QYvUJeC1rXL2UOMV4rMkbm7JSM2msqj1
         w4Ree+2GZhu4yh2MclPU3EPsHJ802f5puoSf51pKBZ76EKhlSyErnJc1jN9maivut5tf
         o9UTC1/quzZ9AnE9ELWJy9L+C8dITK92fHuPbbxdR0Fsw9L1r80Zomj0uiJN6EROm3nc
         88zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576258; x=1797181058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=Pr5t3GC6eJyk2F45qpXGORET+UnPJGVQLOWIAHKcOuapD+H/X8gr2hRzJYOj5R97rZ
         OW4QNZ18e3Xj38bQ2bC8AZps2eNSJMkcOb+tHsPidF9RkMepGs6Eh1e/CiG9Qvx8lLAc
         7wc00WOLh9WNmcDagEkhySK4BZbseMhsaBkLdgILGm2v45a9paH9xUNa8XESp43ulKNU
         DAO04J3GvqF5XVdhP+xgaIKPJSlffXnmzEDbm3JwfVRDFJQ0xeNXcvpvuoW9nWx5GQLP
         aTGipOUVfzdqvsbv6152UUB/Pei6DvbDoBsgxVsVk/TJcEJ7ufSXWwfBLMXk3dk+VMmM
         hg1Q==
X-Gm-Message-State: APuU4Z9Yt+sxDK6NkHuq9XNJTS7fKA92seVSVFnGWLyQHtkrFV3c7iWH
	TNnujn+37tDiI9Q4NDjU5q1hCP7M8pKgm6Q6fsNM5Yps7IvQ4FHmEvde
X-Gm-Gg: AZFdTZeqtGT/wfUydj5Ocy/BTG/9Xu8WsSPE28cNHo1Vnlr91THVV5q/MgUel/Y51pa
	AKsGPo0lFBxtdWDapzbWVOREC+2Aj+pRS16BPMfVKEUT5KPiJbtW4MFjK3aSeJIoFjtvU3y9csr
	Dp8OzWs6hvygeZ5r3JoPK3g+HVG1GUmn2/GyyzU2eJ1WcgD9cVwdHu0tqlSu2wXROMDXnJQVWxa
	T9w6C6CcfwAgBBr/YY3aFWg4zJjLIEXkLBa3tPze7dh1UCvVeRIPLChnNuCpn26waSPs9OHPhFm
	5QjWzg2HLLXVbRhv68A36mbs0aO+6xS7o9Oien6R1QGlF8kQqExCg86sN6w8+n9bkP0SO6wigF4
	D/Knbo56f5UcqsjQ/x1v/uI9uiR0ACwBjemJ9M3Q/MjNvxXXV/FPCmp1c5zM2EkUBD79ofcE8n9
	XKRjtuOz6lNvZhX/E0rZ36txQTveo4hwcsAvYbRVJFBIclwc4tlx/8BlAspdJyamRTQ5btkzHwE
	NKZu/upi3R8HOCzQQ9eePsZ5aYrRjWqj/ij4N18sH1X5aXpLMNx1RWk+BWf/KPLmGQzPQcWisuv
	5eLlP3ykSrrXCOZKP+whvB0zm3h7DC/i1fFDh9L2IdfrWHx9z8gUzU0nw+uvV/yM2Z2e9VCQrg=
	=
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr162961065e9.4.1796576258152;
        Sun, 06 Dec 2026 08:57:38 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17364a9sm89861635e9.1.2026.12.06.08.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Sun,  6 Dec 2026 17:57:30 +0100
Message-ID: <20261206165732.71111-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-5-wafgo01@gmail.com> <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_085740_126637_BD05AC34 
X-CRM114-Status: UNSURE (   8.85  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

On 12/4/26 09:45, Florian Fainelli wrote:
> This is dependent upon the bcm47622 systemport variant being accepted,
> you can omit that for now and add it later when the binding is accepted.

Ok, I remove the sysport0 node in v2 and send it again together with
the board part when the binding is accepted.

Thanks,
Wadim

