Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C51606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zm56MJ7n;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NSDnWGLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=; b=Zm56MJ7nAcHr9m
	na1IFYo2v9DyVSsVi4zNyFwQcLVOu0zbibepgPgyJOmE0RQGf/boz92uhiNm/x2XOmiyDwtD5ht9d
	fi/iCWOGAc+X5+zC1L5SQP5R4uju0+94KzIu10l6QeE6qGTC80cC0U+creyFwauW6lYuS/iuwuqaR
	oInoKyG02BbAMWM2Ud4v8oBG3jNqKfDwcoi7Ovvv1iamTIk+iXtuEnxjFWivilWLejPCURTdWI9Q5
	SYTTGLhnO15+gnYZoa+TSajnyuiUYzaKftO1ZLgTDGIKN9jkJcBT80YpVHUeVOWfvWhjsrwqFLDTn
	GW764Q8s262hbAxZUhcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOVy-00000003OGg-24xj;
	Tue, 29 Dec 2026 04:08:46 +0000
Received: from mail-vs1-xe64.google.com ([2607:f8b0:4864:20::e64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOVu-00000003OG1-3yt3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:08:44 +0000
Received: by mail-vs1-xe64.google.com with SMTP id ada2fe7eead31-7db2122e74dso2988232137.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:08:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517321; x=1799122121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
        b=fkD6r0kD4Bkwk6TMNkM2R6KlXxNhbIxdaQCzYwgYKCt0SroZNqsCwkT4SxPNy4BHof
         vZOuHbD03QjyLyOaKyb4WRjmifbftZTCozJYIA1bSOnj1VebSW7iClPSSauFUAr6gZwm
         iThWeuWuNImalclaXWXP0ualuoDc3Nq6HmGt7Z/BcHZ4q/KMxVC6vrHI2934YxlQ7f09
         Qy77ZrjIvONzWxCzlFWKEe4jYYZE3ZCkOj/bauc1eXw9FxU9oUZ+TIiDpxFcgPBxNFEI
         wstVrVfcsjSBfd2WvwLp6AOeyf+wQ5WHmMAXOvmlMGVRbbtuHTegOQl6CVMJy+GxWBIL
         QrJw==
X-Forwarded-Encrypted: i=1; AL+hErFhFBeHT40tJn3eSO0GsNs+oeb7EJ3to+coHxWAfraUd47AjeOu/agF55mn/FZdSi8UC8T6JDIwuZguDJ+zCr4p@lists.infradead.org
X-Gm-Message-State: AB4q+uFkGhqE2NoUSUI66dkpLVfVpzPl3iVwofmo+lJK9+BbZEv70rAF
	gHNcqRnMvYnnsp5BLsszEw0OAHvAJ8bZmu/UxPhRKiKy8BpuD1qG8glEtGS/UPF9SKiCBK3aISu
	raZO3iVzxqxEVmCEjXhY2HpcUEhLI1AVnftsiqyrGupJis9Lz6XOQXNlPBvvaU3vZtLBIEUBe5Y
	fQu46J2RpN7gqdc/GeBfG1/1DjNYLARM5EnCJCPDLOetwKwlDmLiJlmSUl+9s0s7dXSH9iU86mI
	h/C/dn9qNsIWQTCSdwTlwO26Jyl06YCp3Y=
X-Gm-Gg: AZFdTZei6QZ2Ex1s9Yy+oDVDp5KqqET7JSMvMVdnZyph5+SXzJPjFEy1upH8u2zu02K
	AOCJKDcnXPqZXbYNSATVGEyz7KVVdXEROeRSMM2Fi2odtB6Azy2/d2BAO6PQiazAcS9Uv6+CHqn
	nSkP1JHfEH08E7c3jpGR9yAmRniNVSBd7mRiTEbLQnY/20PdASIewEyIXLevnRe5XBauNE6la1P
	Y/oWIlvfX167f8dZMaCz9VfQO2Cnt0qZVTMaO+NZWbTQO3ryTOe9NfhDx+rUmAinT5nVASyufgb
	A1x0xz9wO+m82PTii4+oTfXcazTJT1LZ3Vpr0hS8KQfVfGFwaAZkrwEXih1bRbo3ZHzH4aui0lR
	CL5CiR1jfzWkRratLO+C6MYsdKMg4ZR5TPn2+kSWXO6zsaJN9TdHyC9YX8aiFjVVkrcsTiDt5Nj
	2cmmVVscfshY5DzmY9X+qjyJI2qL9IM2Jmrt9U6qVt76NGPMxDpUo5qQ==
X-Received: by 2002:a05:6102:54a0:b0:7dd:884e:452 with SMTP id ada2fe7eead31-7ddbfe664c5mr6893572137.5.1798517321626;
        Mon, 28 Dec 2026 20:08:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a3f6e474d0sm1213241.1.2026.12.28.20.08.40
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:08:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2aaf759e8so1230721b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517320; x=1799122120; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
        b=NSDnWGLYEAWoOVQzfFyp2eF7cAZ6t1AAGm6hOKI8qxD9BKUfOTel7aWfeGdnZHyirg
         p0F+Luf2xkG3xplQhKpmZReCjMxXXHuAFBQUT9at5CAdnAmc7oxMRPhZDsobo9f78M9p
         GlCV3qYSqafzHDwDmCiDh1ySpOwd0/Ve7VXW8=
X-Forwarded-Encrypted: i=1; AL+hErGVCmUZMxBQbQRPVGL3bRTYyVOJEOFmZXeCyX/vueCna5VasovLWotrH/MNmDaeRYzZiGFJC6VaHjd+NGdaitF7@lists.infradead.org
X-Received: by 2002:a17:903:46c8:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f7722fcce8mr193894245ad.11.1798517319825;
        Mon, 28 Dec 2026 20:08:39 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f7722fcce8mr193894095ad.11.1798517319344;
        Mon, 28 Dec 2026 20:08:39 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm21341771b3a.30.2026.12.28.20.08.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:08:38 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX11000 v1
Date: Mon, 28 Dec 2026 20:08:37 -0800
Message-ID: <20261229040837.3481129-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154217.559880-3-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com> <20261218154217.559880-3-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200842_998747_C8A879C2 
X-CRM114-Status: GOOD (  13.93  )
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

On Fri, 18 Dec 2026 16:42:17 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> The TP-Link Archer AX11000 v1 is a router based on the BCM4908, with 1 GiB
> of RAM and 512 MiB of NAND. Describe its buttons, its USB ports, the four
> LAN sockets on the SoC's switch, and the bootloader and firmware
> partitions of its NAND.
> 
> As on the Archer AX6000 v1, the case numbers these LAN sockets in the
> opposite order to the switch ports: socket 1 is port 3.
> 
> Port 7 of the switch is left out for the same reason as on the
> AX6000 v1: the crossbar can connect it to the SerDes, which leads to the
> 2.5G WAN PHY, or to the RGMII pins of the BCM53134, and bcm_sf2 cannot
> route the SerDes yet.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian

