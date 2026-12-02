Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE896606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=25kxpnp7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=S0WZ4iKB;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=RVnoYzTE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7KLS5XM1XcyAwhaM2hF9rMYQrcNj39mCUrUpwF4hF6Q=; b=25kxpnp7h6s6+/
	6OY1E5ebIhodsC0Klbh3ucd9oNNz9aAIgyjkh/2PxGgqamsq0p6kGZDkd4qBZxVxq2feqLa/m1gPF
	wSJNg/FrOkpa1JzIse61/9WvJqGdY2B/Jq4H3qOS6kH6AeEGcqiAX4GKjtIzqa0eSORLmaYBL5VN4
	LriB13+d+ozD7FRNRmq091M5TuOBfbtSF2ostORkU+zWM2ueqeA96YjFedWL97s22KLCTvG8Y3Uon
	d6D86sc0ZNSTubfX0w9ttYywNsdDSY5ivxxcHT8B+z6+7tW0/xCQo24eRUXQEBb35vMjM8d5Zg/Go
	6IxImWugPZTklqskynDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTV-0000000AFUe-30oF;
	Wed, 02 Dec 2026 05:01:51 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTI-0000000AFKE-0DSY
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 05:01:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=7KLS5XM1XcyAwhaM2hF9rMYQrcNj39mCUrUpwF4hF6Q=; b=S0WZ4iKBQdsGaW84a4axfKKhmi
	hG3LUpwO0MEOddFiRhlTrund1GgEeOhPHUPbdHh4RKOKbDKpdjJQgKPB0H09fq2nQb9Eu+abuEtZ1
	oMG2tfy4rpLAa2my2vTWoce6JAREcIGSYEcHL0BPQSLFgh+In5tsWU/S8EYFOLCdW/U4wEu6OVMwd
	Kbokl/JRkQbbeIi+nc3YnPxfMgCpZPbKVh6bM8QaoTJK2wRFAtPLHPKIurejicpWZrozRqjW7kzUW
	6tKerXiJdW8aRsGD4TpAElmAy386cInd6S9sDQD4HwrOrtMqB7RO85nwFA5VbPahWtWTi6Sn/iePC
	0O617+ZA==;
Received: from mail-dy1-x1362.google.com ([2607:f8b0:4864:20::1362])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTD-0000000BoQY-3Yk5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:34 +0000
Received: by mail-dy1-x1362.google.com with SMTP id 5a478bee46e88-385c497bf94so993996eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187689; x=1796792489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KLS5XM1XcyAwhaM2hF9rMYQrcNj39mCUrUpwF4hF6Q=;
        b=cOX9MfiHY7VXQp4u9Cj5vpk7z5pzjH9mBrTKbBTjwID6PTUHsFZc+UPiMUUEBJj+bH
         iPIg7oCtylrMthX9NeE0yvhVyC3A5AY9BwKkZN3jjbM6co88XyvZLExj+3rNF2V7k8o5
         Jnie7/VSWxcNYb8tplhx8Bh5iDTvoJLBbub/nZbFpRgGt8VmLQwjKPGxhfd/m0zM9bzd
         KGjBcQZkRwl+cK7pNpkPrLnElNsP2tey9A6HERyu2GDu9aCKns2P1ogGNX2TwbC+I8y5
         CUUHrtosno6DoH7uoUFQSDj6c2jjA9Jl7zuy9sDgon7X7084x13PU0Ve3qYws0HzyJAC
         o42w==
X-Forwarded-Encrypted: i=1; AL+hErEAEfhcd4CpGgT8PE/U6VOzLZAnH7+rVmXqGMRGx6DCpciGS5GZYr34OtJqr2oO5W5G0QaE9wGoLwfKRF1acbov@lists.infradead.org
X-Gm-Message-State: APuU4Z8uFschDDRTRlVRjyQYsoZ2kl1slADAqupnFG6TmKOvItD877ew
	k0Hpvl0zK9gcFLyy/ur4/nT/wvirlcKL7yJk88N3hEF+Y0w2BGFRkvhc6WEWFlDaSlSGwO89LXO
	XhYHGJ91kUe5IwuI80aUp0AAAhATJBEBtDkktLRwR0PM8whlkcwbRnMplWmDr8ZBy8MEstDWErK
	JJIiTBrqib+Tipai7bMJgNOJs0owjkwDIG7vwRbus2Q/rHPt2OwfRzMelT5Ke7ynd4lZk9Zi3Lq
	+0sR1VPVXYEw+C2TxunDKsXDwDyANMNrCQ=
X-Gm-Gg: AZFdTZcUo+DQGBQDda5AXfe3Vv4jBYjLCii/TKP9i6ofWtoB/CxSFHejFBzASLY59BE
	bh78NVV8e9FlC2lI58pg4OE6YttshmTMRZ9fpVfu8h9KbbOva3Db8yQYGj1PBn1dGYliLsWe2dY
	K44NWx/tkdwnIJFX4/X3r3iKr/omCxLsDRMnsWoWGQgiMuE5RCQ1gL9SciDoKg+5KEzZl420kle
	CVRuTeEMh2ALh1k1yqrXudtmDTge9CZULAJINR2dtMFdDSMoFLoRFLR2xRPM0KDMg9hhVVGW9oB
	R+c1z7r5wMzaLRPpNoQVC/N9zFmkjdPJsZQ3w8er4BRT81iGMvXdC9B3FQjkRHdxGZ9N2lYtVTS
	ot20GSzxy6XKUpaKAoyAJVkn9KJmYgSnlWFK5X90MDdQPuztzTdewHpY7ZNhIbmB7kl5824u2ZX
	Dokvg7UIm5WrRBdMkPrLQV/6aF0c/SOfK23Y25YnlQ
X-Received: by 2002:a05:7301:1a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-3869f4ce1d9mr34739306eec.14.1796187689163;
        Tue, 01 Dec 2026 21:01:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385665f2112sm6429878eec.6.2026.12.01.21.01.28
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210bbc04abso238332476d6.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187688; x=1796792488; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KLS5XM1XcyAwhaM2hF9rMYQrcNj39mCUrUpwF4hF6Q=;
        b=RVnoYzTEtjKqlGgCZYh9rjH/xml/Xv1QsqfhKlAfySWz2IY0QI+vUY86ZSfhMcDeHq
         Z7u6p0y3TXd+knYUBtCCsGuqOqSBiDXC49a4Sj6xU1veXmzC79n4qwd0thcqPTydPZeK
         Pk8dFzsQxlAMEwVscWzyVKPoaJeawA8kedvYI=
X-Forwarded-Encrypted: i=1; AL+hErF67SOl09hGWf9dd3l6nohc3/tFtwnMxvZ1IwXgkyv5sAH8ucKWg1IjoLNLfe6xqSRoup88Bjpze+kUW2626+xX@lists.infradead.org
X-Received: by 2002:a05:620a:40cd:b0:949:73f3:83d with SMTP id af79cd13be357-949ba9c6cf7mr7749679785a.20.1796187687627;
        Tue, 01 Dec 2026 21:01:27 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:73f3:83d with SMTP id af79cd13be357-949ba9c6cf7mr7749676985a.20.1796187687197;
        Tue, 01 Dec 2026 21:01:27 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bf848dsm344547556d6.44.2026.12.01.21.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:26 -0800 (PST)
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
Subject: Re: [PATCH v3 18/22] ARM: dts: BCM5301X: Archer C5 v2: specify switch
Date: Tue,  1 Dec 2026 21:01:24 -0800
Message-ID: <20261202050124.4063918-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-19-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-19-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050132_208132_4C18D153 
X-CRM114-Status: GOOD (  12.58  )
X-Spam-Score: -0.2 (/)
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

On Fri, 20 Nov 2026 16:25:58 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

