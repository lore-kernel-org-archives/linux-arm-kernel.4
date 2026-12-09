Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B8A606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IvYIpk6x;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gT15OthB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ezz25kgWURJ/2IMVofP+r+Gjr3qyLYvC1eTRuCwXDNM=; b=IvYIpk6xspG1Y6
	z+L2W5vPYWadi4eYUL+DesTrQCp/ly2lu+cfKHCbs5pJE9bSUwCxjuvzYLx8A+l5fxvwE2KVFKWfk
	LU3CVq4PMDsVOb7CbjsaJ3OYzEsYEjsgSaJP6/cTg+ZHed7kjZ24bBRXy8fjSZTMLe5To6A/7Nwd9
	uIK5Z78GLDkKhkJgvuvGninLamesSFA86fqfASsIPW9ekRPt7ib0jfIknZ5SuzNcu9GgJ0Uuh/2wf
	nMyE7i+yC8RLumwU8eDM+tQVqwmbo+q7ZKX8/GfO5avnn7zem+gcWz1/UwMRG01N68SlF/BiK7PRS
	at+d3++rDJ0Kk4CNqkwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbODl-0000000DEg8-2R3B;
	Wed, 09 Dec 2026 20:25:01 +0000
Received: from mail-dl1-x1261.google.com ([2607:f8b0:4864:20::1261])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbODf-0000000DEf5-18rx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:25:00 +0000
Received: by mail-dl1-x1261.google.com with SMTP id a92af1059eb24-1b546061d58so2560304c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:24:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847894; x=1797452694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezz25kgWURJ/2IMVofP+r+Gjr3qyLYvC1eTRuCwXDNM=;
        b=qTJ4VSNPVinEjN9X9GETRFWGpl4cVbZDRwUUzafNRiWNKPeMXlk5uQddMjEU/DM8RJ
         aL6y+R4q3a6pFu98hVTUsbRySOulo7zsusDNvZeCeqPVaG30x7Fd/shpSSpwgILGI5hm
         GSuElwDGHeQ3xEQrccx81K39XKN7iprFvNLfyhOx+obrlB24nQ1526ilm3X+TTc3S53K
         iUr2vAMxVVDufpNAyNnYzXiEYw77did5Kt7vhX207ZgXj4Tw38SQY15YP+p1fH8LTJ/R
         9DHqyiaz/VCyNb1hrKDdjVEi2mmRfhqV0Q+CycVdIHdRTElqAthBE2mrBoNgMAA1XdqC
         8jsg==
X-Forwarded-Encrypted: i=1; AL+hErH3GJwJe0GImFijvxRXdPC8QzGxsteibYswwu42eg7uH31JiFELNqZ4Wkz9jwPm52NqnHigIO4e1bp9YWSrBEtk@lists.infradead.org
X-Gm-Message-State: AB4q+uGBPD2Krns24gbzSxs0EUrPrvYKHtz5sjUVcr+jEqLVZA0GgxWA
	T2OPapgRF/SbeAEwJLw5YE5QdfcotnvZRvJKvfjOX1s5vUKtkNIkpsk2eyLDlZ2SwJHhfQeKo1E
	wI2TyV2e+qq2N4DJPAuvoAlxxv2XzMRJ+NK1B8Y1law9O6/8L7rDA5cm0VT3EyBosbzKYglH3P+
	iUz3MJck0WucL/fToG7kV8tvvGwIvjMf1+lizIlWTME3Jg5n1weI58hQDQKLAtuPrbKXXW5SK8F
	864TiMCgdPV42wjC0u9DkmY6SQk/XGHCWE=
X-Gm-Gg: AZFdTZek12PZf0XkaQ1kcGtKG709hiKaNpCWyxEZPP2PXEFwdPE7msps2dmUrO7iCSO
	DlBRVkDqb4eENUnsDDQdW/nUBViVAph9EphuxZ7ceChPDC5JNXBOA3WSvaZY6sd5D0sj6o8nbeI
	LVcjmpY7O1Od9fDyxqxW4ym4qA2AR09u0N6KToUQ1VGJJ6ohxqSmaDc+77Ia62CI9NxJlrMhiXL
	arBmz75oYI0QKUd99oL9ov8vtseN/iBRT9WCq5rKMuCYMuW5iYw2er0pgkQYBN2bGbhjltKif+f
	UaBN6KdHX6zf0LeQ78mpviDcTJ1koFiGRdz+sOWSg6tuDiZSqnTgeoAYqpUe6OEfYrs1ntEvp0U
	xSG9Sfpb7VAvbfZAWc9T0Dktf9HjpWOfbLoXjQi4CUx8Rk91xfwd00c0+1M21V+LA
X-Received: by 2002:a05:7300:c3aa:b0:387:48ee:da5 with SMTP id 5a478bee46e88-389bc5c3ed7mr4011017eec.34.1796847893736;
        Wed, 09 Dec 2026 12:24:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389bee6a290sm544952eec.12.2026.12.09.12.24.53
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:24:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso987092b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796847892; x=1797452692; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ezz25kgWURJ/2IMVofP+r+Gjr3qyLYvC1eTRuCwXDNM=;
        b=gT15OthBbBBseDuGEpti+5AXFtfkhOifi3pmF4/KC9/1biKp/WVzlc/cuuMWFOej3O
         FfwFbg1CXHrsTCsgESqyOXpN3/IxcbXBXXX/cfPKytauHx6k6HDiqtt1DYh9EtuV4Q4X
         wHYCbC4H/tEOLkdNoblm2TX6RsKE0O6LI67EQ=
X-Forwarded-Encrypted: i=1; AL+hErHsvTD2VOj97lOmetTGv9ZngNXkivZzBUaM4RogQxbpJtn3CZoOsI4Z5crE0ADtW3NBTSJZctQ2eHepNlzzXUJZ@lists.infradead.org
X-Received: by 2002:a05:6a00:440b:b0:8df:9f99:edf2 with SMTP id d2e1a72fcca58-8e4feffc131mr3723297b3a.16.1796847892099;
        Wed, 09 Dec 2026 12:24:52 -0800 (PST)
X-Received: by 2002:a05:6a00:440b:b0:8df:9f99:edf2 with SMTP id d2e1a72fcca58-8e4feffc131mr3723280b3a.16.1796847891597;
        Wed, 09 Dec 2026 12:24:51 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm2414686b3a.19.2026.12.09.12.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:24:50 -0800 (PST)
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
Subject: Re: [PATCH v1 1/3] ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
Date: Wed,  9 Dec 2026 12:24:49 -0800
Message-ID: <20261209202449.1100727-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207210426.70691-2-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com> <20261207210426.70691-2-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_122455_382067_086EA5D5 
X-CRM114-Status: GOOD (  10.72  )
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

On Mon,  7 Dec 2026 13:04:10 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> The "cpu" label on DSA CPU ports has no meaning: the DSA core identifies
> the CPU port by its "ethernet" phandle and ignores the label. Remove it
> from all Northstar boards, along with port nodes that only existed to
> set it.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

