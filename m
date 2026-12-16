Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925FF606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 21:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=18+w0DeY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oS5c7UBT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=; b=18+w0DeYwtDbaf
	aJkAh4m21V7HifLMZFmCyx/0XikNTkKAk5imNySA9kRDv9KsuaV9ALuB86xp4M9ylkGeULYekxor8
	TUDkG+tfPhH1P4AiF7h7PUPYd1b/hWSLNb4TUk/j6OnY7fpSK039Xsy4pBbsr8/JOJw9LGS//T6NH
	8isjb96xs0MJEclM9fJ5rRoFZpqlAudZ4MW/hBYty/z1LR5tjule0fAzmiy4TugcUcJOshi4T2Zkv
	vwgq0zxMhMhVctcLDm2FpJZ23g3Cn0vFUExOkT+hNZd06RTZNu+T6sJ6bWDCztwqWmVZ6mox4yqIq
	WDuXoOn79BnCpjKb+bdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwMj-0000000FD7Q-2AAR;
	Wed, 16 Dec 2026 21:16:49 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwMg-0000000FD6i-2tAq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 21:16:48 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso19772a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 13:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455805; x=1798060605; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=oS5c7UBTRx5iozJUBBze4B7sfCkD33/RPU9/ReDPCZjMN8qT3c+iQobQMOKBOy+mJn
         BX1wBP519vb2G/Uv+NOohVBb7ma2J/Pxj4YdMjEYrsd0ZWKH4k/xllqfvocE2RxPwFH+
         OPQTUig8g/CsUHf/kdmyj9vEYb96OVhILvPzBg4i+LLaVgiioxBb49GHD3cUjyOS6Jas
         irljWU5XNA72jZo59HOgNtJyCWSDYqXvXr2/UHjOA5rFw2hxaCARsIamw5kSlo/Ikek/
         b/tLFVptqS7NdUJvr8VAdsAX2VVEzsiuYgSEKBmdBVJJhYYG8otULAQnl0EsFD8K1fR8
         +0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455805; x=1798060605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=SEMyqW+2mDnTeES45HTxr4bllNEzD/qF3l/T0uhCrMqL1CV52Rpubp8nqmtXwDyML2
         d4yJHDx9geY/UE5XeNRFaoHQr3T4MctWo1mDYqwVSTowgfNR/C3087zTdQ31kchHD6Ez
         hgnQWtNLdtaRwoD1NqZ13Sk/Hi/qg12st790wviQDunl49gdwrzcm6PmAupagVxF9NOW
         m4kSjMyIDAG3nx82lsNvSTaMLa2MxtRHEYz33ltcBptei0XkizGnezfuqaUVWOHPma3/
         wVR1wlpwZi+JC9/7a542OV1HTpoiwC+/8h8mN7wSRBVJotGJR/POveX4FzgVlB/zMnwz
         s4Mw==
X-Forwarded-Encrypted: i=1; AL+hErHORk/JRumCzuir2Nv5iYcgq1um00nbax5lB35Dfe0FCIBtkvpjWu8th/VUNEOvLPS52MjNsK5v6ts/g8e6cIhM@lists.infradead.org
X-Gm-Message-State: AB4q+uGNirpT+cWoAwuu862r2gE8xVDfc3NlsWz4LBHEzZnnXMuR9E8S
	AEhfcyVjRmXbNBkayqeYX8ZJnVwQzqWlqJ8VpBMEMYWm5SXJN9KdklSi
X-Gm-Gg: AZFdTZdd/8EzcLBzCWTypxWQw38sjwXw4UoYCTGIzLwiuhkM3fIaC/OAI1ak3okvbAq
	7hGs/6vXuq2cyAYEhWs2kfhloT8y4INIbjuve6kZ4qSFBm0V2M4URAOt20kSHEgLSHXjGySuD5n
	wQORg9BOgbcO4Ron9fSYTCquDTO2MvxKRHwNxc8/yjU3KwGitmNvCbJFzPUmyUrEZFo27s7exT+
	AVkcEo5oJnb0V/QchRnt1ryd7dOXhWgsxRxIzkGnscJeeREIt1q8zVxq8WK3bz0IHlNCwlJDu69
	cnmvNM0oTznmJRyjnF6+z7T0dtcbgRwgE0d8rZJQ6a/SJ6Lbl5HRhbChTBCvLbrOZueJrEJ3NwO
	WXtbsK6rlV5HR3RkOursVAKSfqqp3ATkvW5OQVHY/nrEmXzb72uXws4+CyxOKny+GIVEg+xnoEB
	svxPI8aowlUXP264+yTdid+Aj8qdUA06+W3/RsEiGUVPeey7GnQA7nFbkhkdCbOyAO5ft6N2g1n
	39C7IGWk8jLVX+OGzwugJCTi5C+H5x0D0xi/oosQql8CtRzmK6ay3wk1SepMo9bxzSPFlRYA5qO
	gAhhcm0un1aJRWmO+HgPSRliqMuyoCQobqMthGZcUQpBTC7b
X-Received: by 2002:a05:6402:1ed5:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6c95e0c462dmr2609217a12.1.1797455804448;
        Wed, 16 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fc9sm2297661a12.11.2026.12.16.13.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	arend.vanspriel@broadcom.com,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	william.zhang@broadcom.com,
	anand.gore@broadcom.com,
	kursad.oney@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Wed, 16 Dec 2026 22:16:39 +0100
Message-ID: <20261216211639.224928-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_131646_762934_E9734BA7 
X-CRM114-Status: GOOD (  12.29  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie,

On Tue, 15 Dec 2026 23:25:49 -0800, Jie Feng wrote:
> Doesn't make sense to have two people send it. You can add my
> signed-off-by for the patches I put on openwrt.

Thanks. Then I keep sending the bcma series (v2 is [1]). In v3 I add

  Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
  Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

to the patches that overlap with yours on OpenWrt:

  01 dt-bindings: bus: Convert brcm,bus-axi to DT schema
  02 dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  04 bcma: Translate core addresses through the bus ranges
  05 bcma: scan: Fix core revisions of 128 and above
  06 bcma: scan: Skip cores with slave port at address 0

If you want to be the author of one of them instead, tell me.

Could you test v3 on your RT-AX55? A Tested-by from a second board
would help, I only have the RT-AX56U.

One open point is the compatible: you use brcm,bcm6755-wlan-bus-axi, I
use brcm,bcm47622-wlan-axi, like the bcm47622.dtsi. I keep bcm47622
unless the DT maintainers want it different. Is this fine for you?

[1] https://lore.kernel.org/all/20261215223908.177979-1-wafgo01@gmail.com/

Thanks,
Wadim

