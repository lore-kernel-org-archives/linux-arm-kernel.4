Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5704606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lvM6elN/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIKbeuW5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=; b=lvM6elN/CFWJKE
	/Gg32JUz4HzltRHiZeMpA7moBrYlKGV17WK7H49zC+Xv7nkIu4fM1tu1h3qRWO/hMZNXnMXfktF0c
	bgWJLuVPYix039zo2c+YYwecLsUMQaL62fJJQiwe3czqlRhrelJGdZSwTXFd8aR2LY01zJoemjoHX
	x2vVEf3gHBbbOlQJfKxkcmM+GJrLBT2BZG+t+ChOUy/QhmVWwqtpd2+p57RG+AgilEGHvBmFum+VI
	ReNTWGC91gPwdBwtlAVcymM6cR/Xehfof19+hgRJkTBBiDX33UUyhFPGZqfDuzFfAEc/UyCFEzEwF
	z1kCivZ6BKwy98KYkSGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapor-00000008PoY-2KA9;
	Tue, 08 Dec 2026 07:41:01 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapoo-00000008Pnr-2BSg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:41:00 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b10d24345dso34772297b3.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:40:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715657; cv=none;
        d=google.com; s=arc-20260327;
        b=e8lafoWVbCDHG2Jtx77oTvNwel6r+Fnlz6fseSxxhbi5W1/LAYOF/vZXcBxKgDNksi
         XpjCemC+BbmfzhQ17tX+5rNYkPakZ/hzZsAAcQftTmGvaUxFqCnOtJhFuAGmQQZe0N/s
         lfEG1Zsr6IkZIf4xfaoEt1cZYorCgyY4KtY/TF56/F5RIW0ZDm5FaYNuIV4TezVeh/uJ
         YUYEzEa231RMAg3ksArzWkifsE6r7tMwowSfkbMafvvJnurWSjcjUsX5PGeeVL8iMXfj
         u4lckk5oZFZFgmZjdnCe1Q4eqNv5xb/vxzjf0E8szNtP1uDdnO33RzyhUkvxpbpBkiDf
         QVvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        fh=T8CqhggZILqui8aiKv4fUepTyUnHDWtqRzEVuUy5qx4=;
        b=Zjk9yZR+ena9nfgsR0gsLKJSFAMZfhMCLAKwrCWC+xtTi70XK6LXF5OeqvP7zE5E+p
         aWaqLNkziVXgcHAntX+a7j8fyzvln4B3wifxV5bGYFZMNVUsCJEbURHIvCagmUk6mJKM
         R4Ks295rmvan0bef26yo1ZX7TdCGcU/SYKWpRg1LSabUIlx0vozWZhi4vrWtNDNHMEeB
         6b+uN9saEGc/6RnlgCdQWyryehHku3CY7Xeucwb4yLEeBsAo1bCIwgYxF+w7GkJ8moHd
         VVZ/FGQ/qq7eDNtgKzVn5vzxJ91JZFWvIURiXPJWJTMCUQ7cwSTBE/b6iNS9Rxt7qjZL
         sdwg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715657; x=1797320457; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=kIKbeuW5GB2aVwOmLQmSYh/U5Pf6H2Zu3Do1Z8sTo4vM9uoMtZuF8H1OaudN1+z7ij
         wvoDbg30dFMpgFRXVD8WTF1ZnkdgxiDzQZaYte8SezhQVNnUaZQiHTKt8t+0iiEPWuYd
         jBHc0A/4TJ8Vr5vChs8eaQsG7GM/69HlBpG4vbsN5ErtbTJwx8R4ELs8O8tocfyDJ0Z0
         465qHuQb80mwmckFg15HKLMIvrwx/8tyqfWXOU3jh5maziJBpL8I+s96hdoYMsE09ID0
         VDvL7cDbEg3KjOWyRL3pvVtXAf0kdZwOkZyY8byI/AtkUftsJTEJjKvAxNzw79COCBpF
         /arA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715657; x=1797320457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=2ErbFIbfu5VlrU7A2hXw/kg9XK/pXvP85aoz9g4YP7pEZ3VhGVbhdE7fLNGPpE7ike
         GU0Fumt2UJcqU++KGLRHoLvz6g04ftpUB1gPOTEGFtQzbaFCSfGQ6OugZRdpcQFKPsAv
         w3LwhTcK490c+Q2rH5Mqtjo+kELugnQGh+VwMWC9YYKtNQNZG8wNKfC5RdimXhk6QGzm
         887JEMTIWPjdgeTw3AgNlOHfCtwFzvlc/DkVkthFVDMxnNzqZ/kawdsfXYxEGFPCthll
         XRJbe66zB0HIPB77wo1NWpi5VWm/kRqU3cInZik2koKU2qKkGA7CPcl4jXA+So63o12y
         QmgA==
X-Forwarded-Encrypted: i=1; AL+hErEntJiTzzmeNBZc8kPJVHmA3/weq3aMzuKkY6kklKltcWwyvFrqDCiWkfvoupK0oGd33pFBKM0N6okcXJufqVqq@lists.infradead.org
X-Gm-Message-State: AB4q+uGsNGAOzh2Ha9bIVZldRdvxdXOFvK54p89sB6xb+S97ze6tgZ1m
	+HhrHVW1kC5rFyQKFAh4qgIPWC6rhSED0QrrqfbNodsLCPD2n+PibAv3u8aAKpMnBv6mQrAHzE/
	CnJrShUSWm2v4Wd4WNjbMDtpUmbMGtvU=
X-Gm-Gg: AZFdTZctcaDuqo8A8ShPwPJy9u/AY87AfqbhryU8uGiNu+mmkXPdOyeoxAq4TB5Ugk3
	lLnJ0EzRsyoY5M2MXEq6CYNBmwBePDwxSzYBpteWjfvMjd03/KVqYtPsOM0WTvfsRgFX8Gi4Jdl
	AdsUFy3vUg9lAy6czfdjRnmYjzWNFdQTdsFzPskDYRV/6sVG1ZHydzDMI6/mvmHZNJC3ybW1mzy
	1C4MOKmESjBTqDg6rD2faRt0wRFnogYfUKNWYrrFIof5XdOCjClizCtEYtds0Y9O+9PZeU6K93C
	gZyOEX7S1Gk3OYj2oiSA1+KED5tEYGeESyq0ggnpCWI7sVUdPqyG9ph4f1OhpZ/4o94htDzUkV3
	iGoK6FbxRh1qUqLqMIjvZviA1VOAa08AzcQPeX/zfbQqiekYT9mAyxKd9edpKM6aagn87o0iC3k
	7nQrcjCgwsqTUMQUn590Gd/jFMeA==
X-Received: by 2002:a05:690c:7205:b0:8b5:cc63:8114 with SMTP id
 00721157ae682-8b660d4bd4bmr61234157b3.32.1796715657076; Mon, 07 Dec 2026
 23:40:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com> <20261207-untrimmed-justice-525cc8fe8bed@spud>
In-Reply-To: <20261207-untrimmed-justice-525cc8fe8bed@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:40:45 +1100
X-Gm-Features: Aa3M54qKY9b2czTLNcpJFDyqnUoNm5o7WwSeyTsBO5B1cauj8yr8iNjH3lE_avM
Message-ID: <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_234058_567621_F411EE39 
X-CRM114-Status: UNSURE (   9.01  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conor,

On Tue, Dec 8, 2026 at 6:35=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> I'm curious here, where is the actual variance seen here?
> e.g. what causes a, for example, t8122-dockchannel-hid to see both trackp=
ads
> with STM and without? Different SKUs of the laptop?

Yes, it depends on the laptop model/SKU. Specifically, whether the SKU
has a haptic touch trackpad (exposes STM and found in MacBook Air,
MacBook Pro) or traditional trackpad (does not expose STM and found in
MacBook Neo).

So, the SoC alone (i.e. t8122) isn't enough to tell, because it is a
device external to the SoC and Apple could pair any SoC with any
trackpad depending on what they want to do.

Their current lineup pairs less performant SoCs with the "cheap"
(non-STM) trackpad and more performant SoCs with the haptic (STM)
trackpad for business reasons, but this is just a heuristic and not
reliable enough, as a discussed by me with Krzysztof [1] and Yureka
with Rob [2].

[1] https://lore.kernel.org/all/CANpmGNufv4_PM=3D1D1E-KRNQOuCPj8k+sGUJ1Y2Hk=
kAtoSuL0Ow@mail.gmail.com/
[2] https://lore.kernel.org/asahi/20260925-apple-mtp-keyboard-final-v4-0-30=
4c267518f4@gmail.com/T/#mc53edc016ef1484c18e217b941b927bbf86f2cea

Thanks,
Michael

