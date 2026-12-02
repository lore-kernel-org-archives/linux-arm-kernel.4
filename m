Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EEC606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eymc9rdS;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Mnj7ZRX3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=86YISYSNCVc0osSRrI/3uXy/mrrf2TXXR1NAk/MmUOk=; b=Eymc9rdS0bY01Z
	V7T2TxnewHpXfywX6hHkcwJaiQ9Oww24rSUbRH+eOt1kC0tP3lepuvtFS+Z+gv708n5gQpKtkTAmx
	LkhqQUp78+zGa1ALZRxFhDq3SparNNfumeuBE8YmbaHMVWFYDhQ9VMTdcaF9urPqUdMrdiAIt3tt9
	XrdwRsIeNdYndydgbqVTVfn6h1inTkttjcaCpkyJKOO4TPyCN4qNbpEHjns15k9phlHMvVLDQ5hQO
	MBcJ3oUXqX9FQHBAUHvfRyQ9OrW5wvSwTBp8aPf5uaoMNFYb7Qvm8wPxFDR0JE2lZ08jVvC9DJzmN
	mt/63x4vIY7TOzNh72uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSn-0000000AEkP-1gFy;
	Wed, 02 Dec 2026 05:01:05 +0000
Received: from mail-yx1-xb163.google.com ([2607:f8b0:4864:20::b163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSh-0000000AEdK-35rO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:01 +0000
Received: by mail-yx1-xb163.google.com with SMTP id 956f58d0204a3-67da564d9f2so16369330d50.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187658; x=1796792458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86YISYSNCVc0osSRrI/3uXy/mrrf2TXXR1NAk/MmUOk=;
        b=xW6F/0WYlUIuUXOYxy0pt3XYRuhMIda/7Er3biFsC0i+Qz4N/V6FZL0WMoFS1q7J/U
         xLi1SQ9EYlmIQebSGnlWfIU8GIyPBjgrvf6j8/B9BdvuDQ16oOlYyYCOn4Xdra8CmMfk
         SzWnSW11z+ZKbgEy8X2TqLRdtzCaU24zVlUEBR5qJTNqZDatPeQbkt6LKqscuaMAoLK9
         CIaFVshifIsnitLeTjFVOXk9i3p8DUAy5cpyNg61chpU6Tiy8906juCZ6Kamu4g3etIv
         43ne3OdJD1We5ySeuQBSA9lNbkIOjiQhm/TVqXBV5qdHBXhwxHknmIAzRk42jnclOADq
         J+jw==
X-Forwarded-Encrypted: i=1; AL+hErGBUt8Fxw+cYeOJ4pvrDJbp998DBf91mzIHjw7xQ7ghWkqEdvHAjGw0cuT8cUbM7MdSQGkm1yBmhvgn4l71PZO4@lists.infradead.org
X-Gm-Message-State: APuU4Z9QydeXxgW0B/CCua7a1zkFRTxV3i/dGGF1roKAnhjkyWhB8XsR
	fgzKgrME5evUhOlKVqTeinUEwLFAZwIve+D04l3Mk1isXUfjJJ93taY02jWPP5E4jlAN31Q4ymb
	0v687ewjVJYpmrSoVc5KjGwYi/Odc7upQCyhz6VDr5XqghGNMSn7Xi0hkjmL73RjxcTXGRCSwsm
	R99PRSI409dXvoZdlgCgGCVdkFv67RHLQ4VchaeIIRv/8yAmK6HYIFpqtfttRoZts52K10iEUqi
	ARcX+TpQBVp/rgOSb+/siH7cLv6OZnRaeQ=
X-Gm-Gg: AZFdTZcr6Zp9vVS/L9uc5IIRxJJSpnF+iYgcZbdABWLKNxjlG7Wizni4ay4gkQwqD+Y
	qbdL4fk3A4hyERoaJU5M4oaZCZrSnBnR8SPLcdBc30bkKqngtC/qUXj1nNyfwIv6QllBuC9XYnQ
	DJXxCZPMCJQJj0Ei/Z+53UPl3CStnXZa68w/sYADhz6kpXLdw/grXNFUENV9ov/lJ8L6v4+StcA
	L/bOXnkGykrj6jGj5Msx4gPRnDz1AzAwGJM509Qh6NT4OCZZ6GBlpO7Vl93Tlbm1SP3sfMjAwgu
	gghoEqwmy9s2ve/4lKkLoApbWTYUK63iC11DCSnOLoRNvTZgOTtcBW9w5sC70Y+gBehEyrHEJMA
	akZoDwMNi6LSjvgsiPdo1UNQsl6njMwysQ9XfXs02v538pSHRrUTtYk0WLwt9Epa8mhFkEUgomm
	FEdJBsYeFnTHL1zTisMxRw2oBz40+qQx9om3duXYtW
X-Received: by 2002:a05:690e:4846:b0:679:a56c:e2e5 with SMTP id 956f58d0204a3-67df42d0837mr11124167d50.7.1796187658263;
        Tue, 01 Dec 2026 21:00:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67df333de76sm266589d50.12.2026.12.01.21.00.57
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-920ff6971a1so115811246d6.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187657; x=1796792457; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=86YISYSNCVc0osSRrI/3uXy/mrrf2TXXR1NAk/MmUOk=;
        b=Mnj7ZRX3bs2i9ktWHzlcfvdB8y0ldnpjwrUsDqrLK0r/2AmbyQsUcwsQ2rIinzDCtr
         hXCFvzoZFfZ2LAL8qSIqrHOBdxEFrCwNpWXlcnpW+uZZ0Nk4EK4LMr4hbjzBQNVpZn9u
         CHkW5itXrLr5r59G+WMf2CCvPeNCAD+mBFjII=
X-Forwarded-Encrypted: i=1; AL+hErHaDrtEWrch3ufAGkMYCvk5Qhfn7xr65N8ayZqk77S7SoWgytkc1YmiwB6Nb2HZ3yaGg+7s2Lg57I6U6jv9X7Tt@lists.infradead.org
X-Received: by 2002:a05:6214:3d12:b0:91b:d5d7:8c82 with SMTP id 6a1803df08f44-921349844c0mr769622366d6.2.1796187656903;
        Tue, 01 Dec 2026 21:00:56 -0800 (PST)
X-Received: by 2002:a05:6214:3d12:b0:91b:d5d7:8c82 with SMTP id 6a1803df08f44-921349844c0mr769621916d6.2.1796187656326;
        Tue, 01 Dec 2026 21:00:56 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm338174766d6.7.2026.12.01.21.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:55 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 10/22] ARM: dts: BCM5301X: R6300 v2: specify switch
Date: Tue,  1 Dec 2026 21:00:53 -0800
Message-ID: <20261202050053.4063153-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-11-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-11-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210059_798265_E9FA5D4B 
X-CRM114-Status: GOOD (  10.31  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:50 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set the WAN MAC address from nvram, which is offset by 1.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

