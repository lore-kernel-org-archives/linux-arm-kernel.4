Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985B7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JcXQitHL;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BKhvzjVF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bJ0Hs6LyC7IfnrP/h/HjxSeJ4z1YZlTxrl2IYAUDTiQ=; b=JcXQitHLk2R+3I
	edGbscYZSPuGbrVRCTLwqUU5zAKmJjDMv6knfuaAC8jXkRn8LWQRVOj017UeqBpBBToPnvSSLYIP7
	SY4g5lzmTbi1cnLgCXXtDRD2dBwC/q6aS488UyebsSbhNZhp6QRI2uJcGu/E5Inyfm/8wztUiEPbU
	mEaCeE9GpBfz2VTRaDYX4rKXdtF2buMQUjKEsE3VBMvsQdhDKLOJd7hsfgjNmzQDVRnEUkqTLmiu+
	RDr99KBkxkU4XrIOSbVcLT9/bXNZ0W1L5/8kEDqKyBjT/xwPNCo/YXp4Tt+vg0kRe8VdYCvXVoRHS
	X7xyR7aNyxvEdU6fTY4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTZ-0000000AFYg-1l8k;
	Wed, 02 Dec 2026 05:01:53 +0000
Received: from mail-dy1-x1361.google.com ([2607:f8b0:4864:20::1361])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTQ-0000000AFNG-3axs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:49 +0000
Received: by mail-dy1-x1361.google.com with SMTP id 5a478bee46e88-3282db206d3so438644eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187704; x=1796792504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJ0Hs6LyC7IfnrP/h/HjxSeJ4z1YZlTxrl2IYAUDTiQ=;
        b=B7pjuzXO6RCTrZNEZQ+IMhKP47E5roKmixM/CStIrIT3paLKFxm2hPENyOzGtH6nL9
         MF4qVCxnhxIfOGg8QgnMg+ihbtpp0z1bwpwWIctvSJKnB9DPVaww2PnBxIhN6RP6etJD
         jmUH3m5IxhPmacunSjbH9cn6pC4aMnaogstPxpvRiPrK/OQxm06AyYj7HzNQjOOXkFRO
         hkBcaK/zcaiSRl+unLrpH5N9T25JNNGQzqVYhmf4IvRXXqJHRLZZb4ZETGVyHFQxyUd7
         PjSaDmoRfPj55rTz0uQ7IW0UlFA/pbbOVNCfbdQxs7bXSC58IgCQBCp3R7dDULzi6MIc
         bLbQ==
X-Forwarded-Encrypted: i=1; AL+hErF8Ffn/5SyKy4aKwOgRcdFuLGSnX4BR3Nyj0ufTWlQuklJWULOnNMR4LooECrVfTJCOrFeVhmcenKWe1lxxUYQR@lists.infradead.org
X-Gm-Message-State: APuU4Z8y74qZ1sn6k7syaC+Mo4/uis5ORUJ6pw1C2KFvAA+NRuXm6paS
	TmjZmehxx8j2tH7H5BZK7JhnxgqsMmStBojh05cuzrJOoItOCfpEzf++ghNiB6Ji6DPXwDeBhKK
	4DnH7aXs7nberuVanXiCUK3X7g2SOmUVbR5qcnAxJTddAKH2F5cEHe6crbXxKhQWzZ/zOmZi4nL
	piwZlC7Wd6B9gqHsrNqwGHrT6u2mZNBd3KEEqIWrPeY6usEcCFnhPqlEq6z89ByWbywCK8tqeOr
	3/1gnqGt/FUkl89T7gNX9Mtyx5FYaPA6gI=
X-Gm-Gg: AZFdTZek+3fYs5KakY8kjmwz95/vPR8JixmDlA2RIyGR3MX55xBsMU4iN4Jnzn1V/oe
	8PHQKFgmOf4JQLcOdo6X4wx56XWRSGH5LsU2nWUEQPHG6KmdNrm3pGJA3RRzm6SSV3pEzCbvoGx
	1fDE1gHG2USdmXMgFuz7btwaRrUfQbXOcpINhmouMX4fTwt2AQfy7btkMD2+LRHVXju6oQTO8Py
	2iQehLRTOF5d1NK4otD8MPAm0gfc5mvruovYR5k1Yx9kSH8PpHwwajdimVRPorVxVdStMAIhk8K
	Ar79QtaD4/rhbTYNECENEInNzzj4awNK2cGb6a1+6RGBg34hQ4oQ091RgEa1BWUp4/3w4C1TBw1
	nzGx38hWrb90PeVGcHAgNNhl+19mp4LOvMAbDX6JTyAfn5UOLTxKfKHyyyknGsMCXB7tpSmTScK
	mPlwGgf+BsgYem1fCtr6X/OULVmHmunTDH/Ni+5K/qYBc=
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr42676099eec.0.1796187703787;
        Tue, 01 Dec 2026 21:01:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38567cad5a7sm6242011eec.24.2026.12.01.21.01.43
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so150026421cf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187702; x=1796792502; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJ0Hs6LyC7IfnrP/h/HjxSeJ4z1YZlTxrl2IYAUDTiQ=;
        b=BKhvzjVF7FzcChQouBAEzlPLdyLYke4k42SWUOQ70/1rvQ7f0UV4oqAad/CW8v+Omy
         /OIztK7k7tWvkGzH+ek7H3j8kuGbfktRS41omxvGsUzH6dnTUUfhAXM9Mjd0hmeSHEdG
         NoDUW5t4hW8l3o8VhS9rS4XI6D9RgQFgrmCao=
X-Forwarded-Encrypted: i=1; AL+hErFXYtOW/qxrnF5JxDWxSU22AZVbo4m+6AAPEmOcoz29gFzOE6Fm15z3d2t9xNOV+76DkC8jpGmMIwIcaDb4YJP0@lists.infradead.org
X-Received: by 2002:a05:620a:1d0b:b0:93a:2221:5460 with SMTP id af79cd13be357-949baa018edmr6930774485a.40.1796187702124;
        Tue, 01 Dec 2026 21:01:42 -0800 (PST)
X-Received: by 2002:a05:620a:1d0b:b0:93a:2221:5460 with SMTP id af79cd13be357-949baa018edmr6930771785a.40.1796187701664;
        Tue, 01 Dec 2026 21:01:41 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb41c105sm3027794585a.39.2026.12.01.21.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:41 -0800 (PST)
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
Subject: Re: [PATCH v3 22/22] ARM: dts: BCM5301X: enable GMACs in boards that use them
Date: Tue,  1 Dec 2026 21:01:39 -0800
Message-ID: <20261202050139.4064293-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-23-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-23-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210145_795214_89668943 
X-CRM114-Status: GOOD (  12.61  )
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

On Fri, 20 Nov 2026 16:26:02 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> bcm-ns.dtsi enables all four GMACs, so every board probes and registers
> network interfaces for GMACs that are not connected to anything.
> 
> Disable them by default and enable them per board:
> 
> - Boards with a switch node enable the GMACs connected to the switch's
>   enabled CPU ports (port 5: gmac0, port 7: gmac1, port 8: gmac2).
> - Boards without a switch node keep gmac0, gmac1 and gmac2. Without the
>   switch node, b53 does not configure the switch and it stays as the
>   bootloader left it, so which GMAC carries the traffic is unknown.
> 
> gmac3 has no fixed-link and no board describes what it connects to, so
> it stays disabled everywhere.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

