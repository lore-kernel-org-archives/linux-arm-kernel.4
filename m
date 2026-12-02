Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6827B606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0CMp/AO/;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VRpvHoho
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NUO0f/Sf2Vu0HVfCyavYhAcsvWu0yjJIMHvH9tpjPrw=; b=0CMp/AO/vLTgIz
	vGEo5quV+WeMPqJW1NV9t6vyzfZG13q25Yn3TioRxA/PIrHV7VeiDFUjfhDUNkKJYssyYYXbmtN/R
	4igsm71LUXQkaXOcfiWmv0KTHWO4t1+uDr/dOzCWXQE2Ux5evXKFZ1wB3wB4gFeAZ9TBfu2oh7YJA
	axOVamPzFC0na02LYq2Ym1psgb/B3R8Tl1bSj9ct0t9B8plm2Cdqx+IufXBqqkJHh3E7TrWZiQugy
	XaheSFY1fLyE6Zln6bBKlM6/qX4uXljSHmK8Ll+YiR/54ZmmhWk2CsooDfPxzFSPt3F2Dk3JIQlKO
	giZ73iX7luYm7CPf/lQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSg-0000000AEce-1R4Z;
	Wed, 02 Dec 2026 05:00:58 +0000
Received: from mail-dy1-x1364.google.com ([2607:f8b0:4864:20::1364])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSa-0000000AEXp-0qUl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:57 +0000
Received: by mail-dy1-x1364.google.com with SMTP id 5a478bee46e88-386bd881d39so7198445eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187651; x=1796792451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUO0f/Sf2Vu0HVfCyavYhAcsvWu0yjJIMHvH9tpjPrw=;
        b=A6yAA8iSpBj60Wd12cL2B3ia7QabhoVnIGi8XiAOf4OPk/soIljklIuDxmQgaRzbRU
         B+Ez06aNJAAXT0S0Rsa6akEbekzJpcq8ilA3L5K9KhBO+KC2eAaLZZR5GrJ6e4CnHaay
         pJh9lNC/Zem7+6drRu/yAdedxt2Hf7khzgm4nxywnGRckHNgBZuMK6OTDGfVmR8a6kcV
         VPwnLN1Zrk7O7l94hlfIFUTgeweWcINF0dXSbskBSsxr7hMaq6AqJtWe5qBJ7B4SWU2X
         rYkLp9YGKgLz7sff/NlS8g3yN/4NOrHRiyI1wlTP+PB+4jnxqUPVLxuV0JWYM6+5th4C
         Gv+A==
X-Forwarded-Encrypted: i=1; AL+hErEEmEg+752iTh3OF0KUQapLkzaETyEUBpgkLa7VA3vNefaNgDsWs1WJC8mF50uhVTSvuMBGwV6kSNAQWT448L/j@lists.infradead.org
X-Gm-Message-State: APuU4Z+fRGnXXSIha0SdT8d1KifAwaYyrbE2ahYavFG3EqJFjQEVxnp+
	BKQNtQXQRDQ+rr6Wtd0wak9EQ4Moe/eMX8Lh1utjLtt4Xa7rB17R9ni/Br0cfLbCGkrKyivIeBt
	GJIECxm+VShhOiYLjxjPTNeprkt9u4Sh4BZly39leA6kxNv3gc9Soy7/vPvNxsRqGxJtey6Mxch
	lxmwZAEFKgeDzRJFr04McHSsjVZJZ5/hbszbm0RxdfRKQp3ndstcgUcgbPBVSbnwOLTChHfXG8E
	0z+dnRAIhEw4goviW4fH1Od8Guof68kSr4=
X-Gm-Gg: AZFdTZf4cagjjbiBdwjD4PYeyb3rM8CRKK/brZbecbZIaQ5ob31qeA+K3iRanujVe2N
	vxDHK5hP0Nhdwf4hM9mVn9L1ps/LPafMM1Fm2JGBw7RVRgrYrR4ubVjX7M+vaPMNKIRUdz36aZa
	xYLa5HGcV7xJyySAcjD9T408I995CS/7X8hseggHNvepMmtLjAQv99OAz94XUfbD6BsWQ5YfEEJ
	LXX2hXqKWJoH68ukAscQgVTtGiOGr1FmMH8fIUNdU+oDnONA9m0IlmRrJNDuC3GmnfbHBiiJvi8
	3CMnUOUPTTA4hH70fTwp1ICVto7vdybW7W9ZE16HZuLUJJCifxQfTNaNHSDTwM/UM3Hyar5DLi6
	UTzGOoCSmShCjF5BquFnabCq88ZV3lcBh8D49vQdQ+STOcVpBAgDjqBlffMpDtHuPmA5EncJqD1
	NLmhb7KZOA+j8OsXvxwvV9IprRXV+GSFxu7H+e8sLBbME=
X-Received: by 2002:a05:7300:f0c1:b0:386:9b72:274 with SMTP id 5a478bee46e88-3869b7211e9mr35006921eec.39.1796187650854;
        Tue, 01 Dec 2026 21:00:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385667decddsm6661401eec.9.2026.12.01.21.00.50
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210ad74fdeso203124616d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187650; x=1796792450; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUO0f/Sf2Vu0HVfCyavYhAcsvWu0yjJIMHvH9tpjPrw=;
        b=VRpvHoho2EyE+tG4GcTE+NAEB+TYV5E7J9EVjoA4/dB2mNAwgkoZbYSyXtALp2/Wlw
         6wY0LbwP/EDkeHOj9RYPYvTyv0bDYKNyjUeehy/1xIEUes5ON+XPeW8EaXDRQSrCDwrB
         f5cB71eNegFQ9nV34k+A77LrEgQGZt04FjD2A=
X-Forwarded-Encrypted: i=1; AL+hErHJLmOV0CvCxEZ52OaIiViCbbcsWNzuZG0wR1ccFAk0kRSiUUyTgPVmFFo/rgAJxjma5xxsrI4DV+pookmWeWWb@lists.infradead.org
X-Received: by 2002:a05:6214:628c:b0:921:1336:761d with SMTP id 6a1803df08f44-92134b4625dmr564436586d6.51.1796187649706;
        Tue, 01 Dec 2026 21:00:49 -0800 (PST)
X-Received: by 2002:a05:6214:628c:b0:921:1336:761d with SMTP id 6a1803df08f44-92134b4625dmr564436046d6.51.1796187649043;
        Tue, 01 Dec 2026 21:00:49 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm240498916d6.24.2026.12.01.21.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:48 -0800 (PST)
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
Subject: Re: [PATCH v3 08/22] ARM: dts: BCM5301X: phicomm-k3: specify switch
Date: Tue,  1 Dec 2026 21:00:46 -0800
Message-ID: <20261202050046.4062981-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-9-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-9-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210052_250591_8B13F7D7 
X-CRM114-Status: GOOD (  11.65  )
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

On Fri, 20 Nov 2026 16:25:48 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> bcm-ns.dtsi specifies a default layout that is not correct for the
> K3, which has three LAN ports and a WAN port on switch ports 0-3. Port 4
> is unused, so disable it. Also allows setting the WAN MAC address
> properly.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

