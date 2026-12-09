Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D0A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bB8gh1UE;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SuWUb0wj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xx3mcHcu1mIQqoJCuGbDcgzDTmJo+BBm6b3cU6KEfXM=; b=bB8gh1UE9ra4nh
	XT7XwdY1b//wJiILnHnADa2wDPoTkD0kOrq0G5l4VMCwAaVPDNMx0cneeGRy+nT80YiinvxrffKdI
	zUW2o7n5k/No1U7RjRbhYNeQtC5B/W/ai5BHk7/erdqnOHrs7YtsWksmbL+v4MrMxYI2UhaOU8t35
	JI0M99sPp7yhlxXC32+FPNbD37TQz2MVr930JgMLpN9fe1j5L+4jiXGgfuoogCjuOgk3rNL3+u2IE
	NMqH2GOLgNZHYT0ZucVxh/7D3xgk0K7gLErXKBQzrkKiYB6elhSnpo1VXtqIK0Wx/pOi/VmdmwgiO
	HFv3qvE5pzXcbs+nCAWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOE2-0000000DElZ-3HqQ;
	Wed, 09 Dec 2026 20:25:18 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbODz-0000000DEkI-0oug
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:25:17 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-ce14f644f55so507948a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:25:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847914; x=1797452714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xx3mcHcu1mIQqoJCuGbDcgzDTmJo+BBm6b3cU6KEfXM=;
        b=OIFXEBiZ+WPfqvQO/zBF/cCVyHUd9MAH55fDYtjutHLmzyAH5EJJcLozl5JPRGjwDj
         wBtw0Xnt6wdwDmsmEkMqIGSzvKiDj894KgVHhGVXlNlve91aZY/ftag/PX3uczEhkwQr
         AP2qwYFJQr7xEB1Rvz2eGRk/TCMzTtaOkoFgdbb86sNLysKDOyjj7HUUjfDEeopaPPO1
         jstGTxeMWytSjMSiTjPh78b+N1PBK14deLZnfEtRKDnbmAHuYzSpZDdWUZltVz54X5S6
         vcgliojmXU8p4cc8mLeUobainFP8J/bgr+qfZYlpKECA3L9PqLgZIAIswjIhskgxmcJV
         y6tg==
X-Forwarded-Encrypted: i=1; AL+hErGrjZPnBBEsA4WfUck075p0QcqhD68P9y+lPrtC9h3MH7AYV2y/1hlafpAC9n9752/ubv1y0anwvTeDjnuFaxjL@lists.infradead.org
X-Gm-Message-State: AB4q+uE1xrWoEQd3BatD2aLmnOUVxCPm+1JAqg2sfUHWH2FL1SEC51qG
	g/TjIdo5a5RQUVWmQ/Oq76f5KDA2XazWx1wSGDNIPt6rGl2fUnWQFM6FcsXV8rl8q28yzHXXvow
	96fRZ2HR+wpphSLpWk03lIDLk2qe6xExiTbX4cmsH67L0rFFTsLCldtb/XNmHkQq7YF4UrbdWCn
	X1eTAlVdqwGaPAUHXe36ArxYWhFdFQa9UFDjbRl3riF0M0FL+mwx3KmKtMmQIZ0eUPHR68Cw4Rq
	o3vWxv/lAP3J69kc54XrgXpmKdwBN4SNRQ=
X-Gm-Gg: AZFdTZd17x5RTCNNA3Y2GTQK8Zdd1urAQIvJduhY7qieG044sdX+93xNOouhWzDRduE
	wbGAI6o87/CdRrpWuvfP1EzVZ0R3d3/xC/dUgdlSwreHUyugn8xCLAPpVEck2W5ufM0LIONsQCT
	/gYbcs+LsawsIhR7wtZtfKHzlR+U/3Bgv7gI1I9qgKwv/MHyf7nhRmnPqyq0rPVEgoSnhiDtpiP
	h4ltjPqtBQOahyyXnWgqx5AFvULLTnCy3gMVidRrMZX4gMljqOhv7dpJ8XB9zfzXi31yuSw32z7
	H0ZWb9E6svWZctVXO0S1//ANR5xjI9/DQk/MolVaz5KUCBv92SxxYg4di2mJXKexw52FeR7xSrL
	AuqJ6SAOv5noRrpEvnKZIODdLhPGJBRdu9pKXvjD5tUntZnPNV6vDI/XyTdgJC5jbzO24FfHRUP
	caN6FcEX79uPQr87bxhO8PKHvI+B7y0REnHO9stFsn
X-Received: by 2002:a17:90b:498f:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b86f38b7ccmr3881512a91.7.1796847914011;
        Wed, 09 Dec 2026 12:25:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm51534a91.5.2026.12.09.12.25.13
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:25:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1145478a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796847912; x=1797452712; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xx3mcHcu1mIQqoJCuGbDcgzDTmJo+BBm6b3cU6KEfXM=;
        b=SuWUb0wja0+33o1a0KydaPMApNvzLvL1qsD8ALxOgHBHTLaj2VT+MeKm98jpAjFxR2
         VwD3VqIo0HNhLRDQEioDBjjtlItsvXV4Ohv9fbej2XL93ruryWZzAwtVW6AZu5j3hHUR
         DUsnAJdr0n4DElIWZKd3aJnIH32DsdrOBsaKE=
X-Forwarded-Encrypted: i=1; AL+hErHiKMVg/+uq5kKa9Jbln+o/OMzwiLGPkBsyY9lhC706bUrOlqfQOVIMA2/BBjfkst3tNJmtfxDNRmDnz2q/1D1S@lists.infradead.org
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr3763549a91.61.1796847912422;
        Wed, 09 Dec 2026 12:25:12 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr3763530a91.61.1796847911958;
        Wed, 09 Dec 2026 12:25:11 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm120089a91.0.2026.12.09.12.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:25:11 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v1 3/3] ARM: dts: BCM5301X: enable gmac0 alongside gmac2
Date: Wed,  9 Dec 2026 12:25:09 -0800
Message-ID: <20261209202509.1100915-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207210426.70691-4-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com> <20261207210426.70691-4-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_122515_243810_FB1E9B52 
X-CRM114-Status: GOOD (  14.37  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Mon,  7 Dec 2026 13:04:12 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Boards converted to use port 8/gmac2 as the CPU port had port 5 and
> gmac0 disabled. Port 5 is still usable and will be needed for traffic
> that cannot be offloaded by the flow accelerator, so keep it enabled
> along with gmac0. Port 8 remains the preferred CPU port as it supports
> all switch features, including those that rely on trapping frames to
> the CPU.
> 
> gmac0 and gmac2 connect to switch ports 5 and 8 on every Northstar SoC,
> so enable them in bcm-ns.dtsi instead of in each board.
> 
> The base address in NVRAM (offset 0) belongs to gmac0, so where gmac2
> was using it, move it to gmac0 and give gmac2 the WAN port's offset.
> On boards without such an address, give gmac0 the WAN port's address.
> 
> Fixes: 9e649e0daaa2 ("ARM: dts: BCM5301X: use gmac2 as the CPU port")
> Fixes: 7d53e394bbe4 ("ARM: dts: BCM5301X: enable GMACs in boards that use them")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

