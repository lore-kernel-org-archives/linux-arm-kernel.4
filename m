Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453E8606A695
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FGWFXeSX;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GVhDS7aD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oTrSMQqyhZdqtJRtNxsqHJZYY2q6ZUw0R/1mJpgk7yc=; b=FGWFXeSX8b+z3I
	fltRa1VdW0eH3y+oEZcJaymRllh9e5VFlYMUjmbRGFu5Fdw75Q3zNdPjS+OIDPp6HnHIjD/gkZuRu
	cNY/EeFYuatXmb6mmkzL23s38wog3QeyxTxZZwnExiZY/+5ZjUh25vg5PS65yCQLxGKrWBdXBFOhb
	O4qBnVpOp5jm+lbqSpHQLcBGcWnqiSyjmL5IziJKC3nTbJXVGFTS4aVfiPhfiJrMxNp0nEli5Tqqm
	6ErbZohqv4XjaZBNpxeZUKAGmmsVyqMqZWTnlHY8vtLpGyr20P9vsPcp7jxjRsYWyyNPMjSETfRO7
	D6VkCkSaVOg1pfIapeKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOUg-00000003O7I-0xr6;
	Tue, 29 Dec 2026 04:07:26 +0000
Received: from mail-pj1-x1063.google.com ([2607:f8b0:4864:20::1063])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOUd-00000003O6k-2bgp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:07:25 +0000
Received: by mail-pj1-x1063.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so1757549a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:07:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517243; x=1799122043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTrSMQqyhZdqtJRtNxsqHJZYY2q6ZUw0R/1mJpgk7yc=;
        b=y/dP9rFgQDbOVpeLthFeG+VSNLMqYbv+yNZgyW+LB+IvPQnRgTjmzMQK3/nSaGJmwU
         VxWBm2cTnvHdagcJl+gduLPVqf9T5Ux8myxmZ/KSbQqZRzJfgXQ14hkdJQzoa1/IyQ9N
         Yryri96onSP/JlGmZVqNUNEIZaGT+AU65Haxs8eMafL2IaX/zRB+q6ZM7lPoPUs7BZ0s
         /8mDjPiA9nxQp8Mw4EG+YKx05sb0yG6TriIOIHO4KrzMD3UA+BS2vKEdADsJ0wA9/a50
         nPAvVFMBboD6teJKe4RZ5asKtyL8yJ/Kb4Z7DBA20Lvv8gqmK9kc5pgP5tLzCx44Dpf2
         ocwA==
X-Forwarded-Encrypted: i=1; AL+hErGcDWj1ax+sQnjfWBmsjOOajAB61n9q+IDgpaX7FEA/dJwdlIK7VRkM61Xdmw7XgjmxS5F4+wpgJHJWgccsHlAL@lists.infradead.org
X-Gm-Message-State: AB4q+uErd/Y1j5Sk7vBSZAcdFuxypRTZ/fh+nu79RMkbIYUOymG5jCel
	8h6RK/pHp7b+pUStR7534GO3zix7hFawFqvaBq2bwQUP1H2HenbSnynQCuE7yY5TtSFg6iLaxkX
	9ZtCD7/hfEnrjFltn35l4LQKfddVSN3lFxgExugw41VxHbMob9OtDizBSy7SVC0TQy+4FBZncUy
	il3dracqLHEw30OziDXMbFGAQwuzt4MhnWaww8jLVyGBqW6uJr7p0lUhzxNuzWzwkgy5kuyj2Eq
	3KLPFOAY82B3QRGP4vzKb15WR6KRv3Tm1E=
X-Gm-Gg: AZFdTZdaPQqarHThCiebzp17LIs/VETa2EfCQplIZaCIOc6smFTiqWUEYCszcK92gdE
	oo7jHbw/S6ogXr18zNFmsakwq1yXGU7cdoRVWn/LUxedHIfn7vlqMcPHb2N2C9quK7+hhVUdAL1
	otqmUAjGsp1ZZAfH9uwdMuTvrzwRLZq2Is0FXi2Ir1PBP80P7y4xJYC6VLwgtYrGNC3HSn0tMzn
	eeMMdVUEZjWbaKQ+T/lYckxTGu361aaajCAmYZtFFveCuNC7bgzBzK970P/VOqo/+3vNEGrP34f
	PGCZpjRMjzUlcCtFVIN2HWSt8n9EvlgmJw8Pn8wAVnUKPCU6idfCrcb7XVAiFRif7/xcMXUM5aT
	BEpu/p8aAoeUaL66VG6eUjIHldFNGR4iCDZJM0JCeOEAJ2I1i+jg06NN7a9WGQKJk56g0OiD8TV
	GqlueyUR3aHqaH8wt4rYQ3/LzSI/404B/EgGqX1uZkxSkAZnx9Be023A==
X-Received: by 2002:a17:90b:3c83:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3bbbb4749damr15970889a91.32.1798517242503;
        Mon, 28 Dec 2026 20:07:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm21012026a91.1.2026.12.28.20.07.22
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:07:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so1069929485a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517241; x=1799122041; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTrSMQqyhZdqtJRtNxsqHJZYY2q6ZUw0R/1mJpgk7yc=;
        b=GVhDS7aD6RrxfoiiAuAvaxrpVXoSB1GhdPknY43C/hBZUO8BvRQ+XVyxcAX4K/cIHp
         FeAOgz0MF0K+ACE/PLNPyDvRkC8APfj9TQPvclQAnCEdF0e493qeyo0RAkZi+VPPDvdw
         R4MGEHxORUQfNzke5aybmB8yzBqDJi7cNWmLY=
X-Forwarded-Encrypted: i=1; AL+hErFq/enCkSBRideaZrcyRIdEAjujfWbamUHpfaEmGfbN/+3+mKNCmINxZtSWG9hBkyNblZr03FqzycwZfLYY5Qkd@lists.infradead.org
X-Received: by 2002:a05:620a:7101:b0:955:ead8:32d1 with SMTP id af79cd13be357-95627d161c8mr3710860285a.6.1798517241183;
        Mon, 28 Dec 2026 20:07:21 -0800 (PST)
X-Received: by 2002:a05:620a:7101:b0:955:ead8:32d1 with SMTP id af79cd13be357-95627d161c8mr3710858685a.6.1798517240709;
        Mon, 28 Dec 2026 20:07:20 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95409e1bb06sm1933009585a.36.2026.12.28.20.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:07:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vivek Unune <npcomplete13@gmail.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: BCM5301X: panamera: drop cell properties from switch@0
Date: Mon, 28 Dec 2026 20:07:18 -0800
Message-ID: <20261229040718.3480765-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222003420.75744-1-rosenp@gmail.com>
References: <20261222003420.75744-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200723_659157_CCBEDA4C 
X-CRM114-Status: GOOD (  10.70  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Mon, 21 Dec 2026 16:34:20 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> The BCM53125 node has no addressable children (only the ports node,
> which has no unit address), so #address-cells and #size-cells are
> meaningless there and are rejected by the b53 binding:
> 
>   switch@0 (brcm,bcm53125): Unevaluated properties are not allowed
>   ('#address-cells', '#size-cells' were unexpected)
> 
> Fixes: 2bebdfcdcd0f ("ARM: dts: BCM5301X: Add support for Linksys EA9500")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/fixes, thanks!
--
Florian

