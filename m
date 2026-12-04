Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB1D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fFMuHAH6;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UJPVMx21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=; b=fFMuHAH6HTH28S
	j0ItGyEkxfNksmbkV3bIO61WOky6DtnwWVH9NwAar1OdVZZDVFS3+dhidrXQEBCW8/M+rhVkfws8I
	ZqwusfT9yHc8PgMXqVVyiWBb81CYPGEhh9zAXImAVkAf9PLIv4gD8pJe99Xtyt52V28U+EnyBhBmL
	4DUf57lxP2xVdBh70r3HaIk62XIta4Cc5mUa6zYUrYmbBet6FNuOdiNAZOXz/Oq9iDSLK+oVT1FNh
	rYG5d1y4mEeTHZOxzCgRh+dBVWA2WdCOmmiqkufUaOw0Z4/XGx7bgLALQPWhQfNfvBLVAqUpbXzTq
	0iS87uuWHATQu1J+5sIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSiY-00000000KTP-14mf;
	Fri, 04 Dec 2026 12:48:50 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSiV-00000000KSp-0yII
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:48:48 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso397907a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 04:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796388524; x=1796993324; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
        b=UJPVMx21bmXVXiKWsFYoaJZuiXqwTl/ban8T/dOr679cX/Tt69uifCs+bsdbUGqfgI
         G55YaVAuDKhBPCVLtyt0yoMXE+y9N9qJd4aD0yn7K+aW0w6mbRrvSc5bbX2l3eLPc0HR
         sVPm4mNtg8GpccHJYtiftAgR1wvOOtCBuNT8FjesBSAmNbz2jgU5LVASfb2TVU+BTxXJ
         eIov7raNWT7jt0JrxzMg+PblMIAIDljsF+Hbb5yADR9eU+dQXNIrHSwnCwGNVSOACz6x
         gN/jeGHuQG5Z+W6YJ1IlMb8VZVgyAqxEdMlHMZHu0KDisLUqnTWSvhZk+wFcCWiSK57v
         CSLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388524; x=1796993324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jsbh7EKOo4RTlC/gN/9vBserzRn0aCLLunPeEHlL7Wo=;
        b=whc3uqMNzea1TkuRyvCuZ3+Xr0TSAARkY5nO0RPWQUPsRts7UrRcMryt0lDMMagLTe
         cEBTn9bkQumERPLQZje+/BUWsOO3WECsQgW2lr2T/sZ8isZ5VRUnu+/WfB/dqqEDc/gy
         KHJA+IbdCBNkXnnmFv411YN52LwPALTvIirrym1jWFAPGuaIxkLzO3VoX5ICf4rR76m3
         nGBJs98bt7vKXQy3zb3J0knUThckkihZXBcnRSFSjLIG614RT8ezSJuaZp1BnFdHR/hp
         bWXPxF8Pfxt6sabMJldExYGSuNxDC3V6+1kLQ4CbhNAXUh12hcviMaNXM6qvxuQA1HrF
         kqpg==
X-Forwarded-Encrypted: i=1; AL+hErH0AdkGqb5RQtdB30m1kug7GesH6+ct3+3KJqa2EDWBYwa1tNhGOTKOkGrifHmHKmsb7ZQ+WtQG58P46qQ/dTSV@lists.infradead.org
X-Gm-Message-State: APuU4Z/SRklfnSe+gvlmd8bu0pDOQ4BVFm4//riY8i/SP3FNvc6F09Al
	Z9dPmD7kGJ2idhsZvQkt8m9gbo+3fnwbxfwua52KThzMJjVwzI0gHEPUcNQcLI8AtQ==
X-Gm-Gg: AZFdTZdl3OhjPNW3bdzNbpup7LluL00ws5TlwmRaVx4FWROFgQMyXSN0J83BAdgh000
	8NF/6eOKpjmDKOvv450GJJGljnGzIWDsZ4slFD0lIbsvko5Y79mz7vD5Odby0xPaB6HW8ztPKHX
	6NS6MYFmvb4aTTfNLLokgR9RFwBu5x2FXlIHQE8HxX0Jdsk7TRIy0Rgx/r1AS4TuzBxYMLeRYmt
	wsziRm7wRkppYZ5Rxjmm24vtgk8p5HB0OfZkWDP8Qw+cTJhoT3zQOD4zIYX1gfvBvdT1pHnz6Pe
	12Q91lEyB1KkfV/79rXKx06YTYZEVRgYFJcHQulXYCAF0AndjaCZqb0vScPMyUd/HJerXgIhPli
	Sbwlx6x9wDGw4u1NFiQNkgePEk/Ximmdm9zAh2nbweZ6RG2+TqvRxXX7Ks+CLmi78WheIX7hq9/
	6fNddLZK5CMYWEbHcIH3S1SIEh/e+aA67/+a6nltzw1dmXLbobJvVObEvARqM8uZCratp9N8TzN
	8Nfhnu6rUl7m4RjlCp7oPiUQVUUDdmNwbe87FugRgu56X8rc5LlfNyM2GbP6e+Uj9eOqotkEi7q
	HHjfu1Se690wEibQTmx4pnVRbA7wLjj5AJgdLgS7FHirpnjrn1A8yOyJLX2e1eLPx+iYd/gSvds
	8E6LaEpxtB6J/M97iNSA=
X-Received: by 2002:a05:6a21:178a:b0:3e2:7643:3098 with SMTP id adf61e73a8af0-41562b1536cmr2071526637.67.1796388524334;
        Fri, 04 Dec 2026 04:48:44 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm1345405a12.4.2026.12.04.04.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:48:43 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: maxime.chevallier@bootlin.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Fri,  4 Dec 2026 19:48:37 +0700
Message-ID: <20261204124837.4080821-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e2b7cae4-92e9-466b-984e-b7331e420e13@bootlin.com>
References: <cover.1796106489.git.jjc@jclark.com> <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com> <e2b7cae4-92e9-466b-984e-b7331e420e13@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_044847_519712_09943C40 
X-CRM114-Status: UNSURE (   9.02  )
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

Hi Maxime,

On 12/4/26 13:35, Maxime Chevallier wrote:
> Do you know if this is "gen 10" specific, or just for the AgileX5 series?
>
> Because if it's only agilex5, then you shoud create a .set_phy_mode()
> specific to agileX5 that could call the gen_10 one, then do this pps
> trigger config.

I checked the HPS TRMs for Arria 10, Stratix 10 and Agilex 7, and your
suspicion is correct: this is Agilex 5 only.

I will do a v2 with a .set_phy_mode() specific to Agilex 5.

James

