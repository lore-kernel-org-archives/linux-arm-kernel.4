Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B639606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MNd7r6iN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLfl/+tQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=; b=MNd7r6iNv9VMNw
	Apm1JqVAbSRZnhsM0Z7w7hlz3Sp+f0EDBcWKF0mqGhVIE4csQlrvPHNZfrt965SKqyfDPV5bgmhVd
	Pat5CDy3e+fru+q3dKe8KUBsYcNbdmtqxNCsz3RtAkfgoALA6bwelDtc5zAGSVRF6PXux10MnSNE0
	i00kmlM6FAZm6Qampd5oAf++RjaSyQKok1UPnp9DOVepjUIIvphvcC5nfkLGPSjB6oyZDLtRfjiyv
	RPvJauV3uJ0zPklCKZly08Ck9ObddW6WA2Z/6MTdtnuKY/osynGxBSWVqPiPBXZ0lZrtJzoOXuV9i
	MEXtALN+iWhSnYI/Ldlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaemt-000000077r2-02gV;
	Mon, 07 Dec 2026 19:54:15 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaemq-000000077qG-2H6S
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:54:13 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1831665f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673249; x=1797278049; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
        b=sLfl/+tQDvz0/XLY78mwiiIKVw/Y+QOc0duQonGtlckC44cpDB1G7tfmXEPi29BMSx
         h6qaQVnPrV9yi1OV4LOOJaDznTdcLuGUs/ssLKOGNKX9pi0xI0hNcNfHF6XALrqROKhz
         NnGo9E63mRzOigYy1kzMsXCQtg6Lq+6VMnkeOSCoPQn/HHoQaH5ZVFpbVijJ7drF3cNB
         gzhbyGfZbnNmMLDCppsnqu6Zdf61DnjKRKgU+Lb1XwRdar9WQpOHdcu9qCiKy2bU9pF+
         k/L3FFRPzlMLpXGeZ4u9sST0Dx9oz6HfenN3qNF4XwWa+4JiZZMT3g0H2fL54sE3wxd5
         c8Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673249; x=1797278049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
        b=At+6+rUM+2Ya6ZeJVbBYBAonsGVhLno1LHNdwIQ0S9injJj93lxdTZfOkzfwbB9E6q
         60Xk3QBOMcJGfp7tAoQwOH35EpC43aRBooX3kTtcZN+LYlYPmDpz/QmlmldxoxrdPxey
         axehW8xYkMccCDpzfJBJayYfiHdGx4iLB+wCA0LugAn+bLmmtRQ4IZ/QyhdBPOrhtkiF
         jCuSzAvfrfk5RXr6X+wlh+othQ90oiMEOpkBpHDDsu1OILn9kw1CxiKRDENR0UA3Wsf/
         mkuzJAQ1+vhMeJ/3H4T3EdSWqfAN+F+itIJ7qB0KbvwG9mMJ1Kefh3cDypP+WV7ZUl5Z
         4XYQ==
X-Gm-Message-State: AB4q+uHkFQVz0MmrbbEK5QlD2kTQvpJa3DbwqE4CKjr0ojhZKbKjrLst
	Cow6OnRj+jGdp7McFIkz9q8PTNld3ZuGiQ3qQ0gRM+1om9F2ULpBrnJk
X-Gm-Gg: AZFdTZdUZZ5XiGLct3r8vzjts6Qf3pi+xh2VIDxO9I7Esu7hRuLRTX5Fy1vf8M9TZQZ
	wvmdYCd5ps1/ynUg7WMP7G827VyjnvdCEENIw39Xseq3uUE/9XTrjwJoEVTw4gIdkzTlSmMrLNe
	pv8ZpPY/MNd0WdGM7NiGGiyzan22XFu2Bl2pxKWDaXwi3sMj/jN4IWKdN6d0fHOtlm8KJWRad3Q
	VdlBpr84Ad3lZqIm5lIs8zoWaTp90tOvYkdKsrOk+HvEMwI40+sv64Z7GRtjBPZBvfMnG195bjZ
	/5eNu3Kwg3q2xel/9SlV+yvft5m1wjbEVvtEeQsep9uHCMmfmdhOCbIk8GqEALaQgtaQicF13Q/
	nKlL8hOnYb9RyhNwlAiVLFhQkVlUaDxzjxNL/VI9X7PxutAJSIf5PWNC+Sn/N9HwrF5pvA8GeC+
	3cljkYeDTC/aup/YgoCReUyM+NhOxiHwrnghCQQWb+DSery8Ccq/5AFKJvN2vFVHUOhyN7wZstk
	O6K8UqQEO6yNGcgThMREEtadlNMPIY/ZqlgrswlffQKm5BhKpyVlgq1NQN+YQEUPED2I/5C9AjQ
	Q1CU1oPBCFS0tfdWdXhfBnOqr7ZDN3ouSBWZTPR2Wjoe1mQ=
X-Received: by 2002:a05:6000:2b89:b0:4d1:5412:fc56 with SMTP id ffacd0b85a97d-4d1e8dbcef0mr15163933f8f.12.1796673249122;
        Mon, 07 Dec 2026 11:54:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm26861148f8f.35.2026.12.07.11.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Mon,  7 Dec 2026 20:53:44 +0100
Message-ID: <20261207195345.14981-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com> <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_115412_611157_CE2D3D5B 
X-CRM114-Status: GOOD (  12.89  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

On Sun, Dec 6, 2026 at 10:07 PM Linus Walleij <linusw@kernel.org> wrote:
> Don't do this, let the watchdog handle the reboot.
>
> The following patch is already applied:
> https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
>
> I don't think you need any other patch so drop this.

Thanks, I did not know about this patch. I tested it on the RT-AX56U
with the reboot node removed, "reboot -f" works and CFE comes up again.

Will drop the reboot node from the binding and from the dtsi in v3,
and add your Reviewed-by.

Thanks,
Wadim

