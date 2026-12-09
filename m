Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCFE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=swpr1qmm;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=IAujuQns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0gXCf/8HLBftvDaDQJiP1+IskeeikKIZftvC4VeZrGQ=; b=swpr1qmmqXduhU
	qWfasmRkervUmwO5eZ4BOgry3TbvcAaqmO+hl20sYfBlZTsqRphWVuuIp/ZXNHI1rkb9BKTzyaQgy
	KvLPO01tuygxF7j/78XsccB/1x/cnCwcga3tFQIGFmQIvfULxFFdKkILYgBiwskn7mQnqvtoZwpXW
	a4AZyYBYE/p/lmJI1sEmpWtmBqne2j6MgsFl2eGiSjrukF5MEzz7lU34Xalt+Hfnw8itksUdSa7Z6
	6Q83L8niTBQkLqt6/9t4bzHUyDUlFrJKyQwyAr2BkWruTz5w7LkVTnb9qO0PL/T+Yjpl2bUD00+sH
	FsNQqtJJD2VvBRmTAx2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBMo-0000000Aznl-0RiM;
	Wed, 09 Dec 2026 06:41:30 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBMW-0000000Azm0-2RKr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 06:41:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796798470;
	bh=0gXCf/8HLBftvDaDQJiP1+IskeeikKIZftvC4VeZrGQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IAujuQnsvvXl4rflHOCb5Skw0VAtYaSFiCXJq6obt3haOqdItj9WvlRbKPUetbHLU
	 0D2QQyznWmaTu7L41FU+yoScXUPdsybp5vlTlJ2dUDHFSf/JfizN8HP/J7y/amBfHE
	 OnpBqYT2Pb8mw20kOxEhpKNNs3+Oi5KJieeqDI/0LdirXdjhAd4aMVV2A2kOqEHRcV
	 Au/fSZid4HKDkFvJnrzUyu4Li9m2A7gC0ClZtACTmLmifmGCXszacvD+AsKhFOFI2s
	 VMJBF1CvwrDNWyvUIe1CVYAcjO2Mx/LhlUvHryQIeI76TZrR0IEqeja1PuKVXe3pat
	 gS8NM/a980oVw==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 58CE56151A;
	Wed,  9 Dec 2026 14:41:08 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Zi-Yu Chen <zychennvt@gmail.com>
Cc: ychuang3@nuvoton.com, schung@nuvoton.com, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mkl@pengutronix.de
In-Reply-To: <20260916051827.919538-1-zychennvt@gmail.com>
References: <20260916051827.919538-1-zychennvt@gmail.com>
Subject: Re: [PATCH v4] arm64: dts: nuvoton: ma35d1: add CAN nodes
Message-Id: <179679846829.1001522.6630651700762212704.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:11:08 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_224116_832982_CCE8CED5 
X-CRM114-Status: UNSURE (   6.83  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Sep 2026 13:18:27 +0800, Zi-Yu Chen wrote:
> Add controller nodes for the four Bosch M_CAN blocks found on the
> Nuvoton MA35D1 SoC.
> 
> Additionally, configure pinctrl and enable CAN1 and CAN3 on the
> MA35D1 SOM board. Also, update the APLL frequency to 160MHz to ensure
> the CAN controllers receive the required input clock for 80MHz operation.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


