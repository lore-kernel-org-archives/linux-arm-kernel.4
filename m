Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD699606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R3cN5aqX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gn2IQxgH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=; b=R3cN5aqXFBRiLE
	WWLZybUqhFkZ/iUi1UKViSBUcNmDPmI2HGk4Zd4qctZ6g8vl28m9t9k4uoJ62+c/ykKnrs5MuCMlG
	wEI3kiJBNNcQ2gBiUUakJbnayo7nM2dLRFpGdelPYDTQtSdoMbpK9x2/vQY/Y3srVAwMWtrxQJbrE
	uwgfyTLoHwAJwGFTsVAZsknxrl5ygyRyM1J7R6fFotKUcF7AdQQKVO3Z/9wAchI61feZwskY1Bchv
	5jHHVBNGIu6oXt+t/3mpend/YHIRM3KsdEUR5EhcNv9xFiOFpiGGQ5xaxEssJm+PvdJFRq9pXbs3s
	VNzjcMiSZ+ikfg+EtTiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH7u-0000000C2z5-1Wla;
	Wed, 09 Dec 2026 12:50:30 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH7q-0000000C2xS-3Qxu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:50:28 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4d5e645d1so6239567b3.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820625; cv=none;
        d=google.com; s=arc-20260327;
        b=r5Emq043HCynrVSDrC0NBWJAjq2RCzsP3SX9u+wx8IU9pMABW3RDHLx0BF4ZsQsETN
         V/9EM4sIq/XZq8RdwizvgM3tgrjDOQLU5YoJVxub585yEgAhdcn8ZcLvsvE3FpRZjfJG
         u1M/RM+C1InLbXGHXEj2+pjruXihBZqj7q/UDf8bna4m3CFAI6o1BUHX/EUxBrpzPLjd
         nqLdDxB2fxy2yAZWdInOGHFBvujzC8U3LhiO6ZEeA6MXAr4S3ezZ1NfuwPP5rumS+Jea
         0D9VpEC/3JA56rMtlSX2JHmJTyzGcm/NUlubHLmy+HQsM5NvI4/BJUaaICynPtcsvzwK
         7C4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        fh=814iu184XjGh5M3hJwvHnvEPXi/FzidJ1wnVA0zQXCs=;
        b=S1Xn65F2AmxzkNzM9ifwE2sMW27O3gm7SpibdHx8mACdppUpgCa4cPBSOWDTcQPksA
         2YMYEzlncSo+1f64pKcw1T3JjRlZYqAjTv3kHdGc+EUmMavRW1bldh9Gccqmp3dZJLDk
         d+YW3Os9RE3Mp42vULHypZjod/+CuHWHWsjyIcxC8ID5Xf9XwwWARUNl+MrRb5+aRLos
         4BzeBUMZUvHhK6XqQUQeQXWhtbJ1TZu7F/on7atymQjXn8ByUNTxDUbGXGEsRcxZ1Wd8
         AKXevVxRj+EORye6r66TJX6sWpl+DjSr9idyS3MgYjX0DkkSMGazLCO/xFWUNIT6PgLS
         +sWQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820625; x=1797425425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=gn2IQxgHwzitR9kln/unGMzoFQ1uPu4IASDBOjXSgoozv0kwxVJRrVd9hpiKDj4HPq
         n1DGgAF5pQC4xcSD/Z4U21TEhb+qtAW80khUMJ0bRTazBkOtAM5t46gYiMFtDy5CUhun
         +KaQeI2YsI5qbqV16Sewub2HwWFilUxcXeJP2bkkFkQYXqSGnSIZZTSrZBEyqOlUuYRO
         6zWdjuh7i3g/mr14+UiL3YRrTzwFq/hpKPYuRehJoT0FnpB8PxpWnActB+MaPXNeV25L
         QNUcfr74CNcLKH2z59p4EAZNwWDeZt8t3Y/NdUsDyvq5gVDUu+Xw1bmhEwoMMqT40DnT
         Oe1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820625; x=1797425425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kixyK7fSnR7S6ThSekyD8OT5Yjj4TUPzaFFuAnNhpXk=;
        b=U/uxE54LlqGzTj+UyI2lZEnAlOXCvCyK+PpKUEM1mvRyfsfoKjCW7WUsrB9mVyhin6
         0RxAEPa4sN8UAlIzmUIXAy+lZ0Qii0+XOkKPmgH2Rav56NjtaCeYBwaXNghGUoMrB56X
         vV61P9Cfj3GcV0gsqthkTjPXvs+QaivJTEe7E78PxsQcZVRU4S5hszHRWmsdt/C9K0v+
         R4OqiuYxuK3qciAbw9ja2fjfuvHJ01VPzVhUms0LZkmYBLU79Ek6gwzG9oDcfz/LTKqs
         /wJBAFuuhYB+dHNukofKBFpw4Po89ZdzauQBiUqtTjRDJAv9nMqpyV4QXK8jBgZyhZT9
         Fr6A==
X-Forwarded-Encrypted: i=1; AL+hErHbgitoqjC35Ce2vlOEsZNaypXwuxUPO6UCojaV2kQp1FOPyDDXsBSL3Hs3HGRksHUQg6cGWn2uC9f1583S+Co2@lists.infradead.org
X-Gm-Message-State: APuU4Z/LlNvRiidj5q2wWrUVmku6WcDi9bsxcUA3VGGfUpnSO7Qp3Xm4
	0eQzyF1L2aZrR4/DE2pvRIOmdAN8sJWpcugJdbTFL65eWXrrHHe4PLAP6ZCALxmdINbeveiZ8a1
	XH9g3dZBkRdHWEOplRHJpSz+Grf1WdFc=
X-Gm-Gg: AZFdTZdRKAxLn/HrIV+lHM1/7Kpf55IBXVOSvrPTjcH0L8YuiLKhDoCToM4Wdb6GQyk
	em3gtfW5x9Roc3DbBvZeIOLu9BBfodsVhNIhklcnFuTEdJkdohhzePASSlo7PTqvCAonyBFpJhK
	GjYc1hR0zhMwLAuXDP9GxsNAxvcdSyGA9kTRMx1XtwIkRkqkebUjgFJmo+vG/IMX5iGGvfkw1aB
	RiBPZmUAWhsJQhZ/TVboYulN7kQh0mVkLS5IcE7LT3NVIVRUs76jA/TftwJPieoIl2z8KUo3Hry
	hhPUelFp4WEykLFGM5pw2CxyGnrNV4C7V/DijO02Ek1NNmnKrKHJ1j1MZE48xuQ9Awknl+L47Ov
	0fOvM4SQTaGMijrvj6XnUSwcknCmZ7it/5jLF89OC5j8pf5d1xpqVlktg9oXBqz1mDiYDRwOPbW
	XtzAhEoXq9A/YuATfNAPxrycOm17OV3YdQTW1rCjyXDJsa7jCNzWrKMECNvczS1l66jJKwFRVz+
	X0ZVpTS3brMTk8=
X-Received: by 2002:a05:690c:c50d:b0:8a9:e801:231c with SMTP id
 00721157ae682-8b735a55821mr8169117b3.20.1796820625450; Wed, 09 Dec 2026
 04:50:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud> <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
 <20261208-endorse-bazooka-046a83f79a0b@spud>
In-Reply-To: <20261208-endorse-bazooka-046a83f79a0b@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Wed, 9 Dec 2026 23:50:14 +1100
X-Gm-Features: Aa3M54qm0yJiOdqSzbxrd4o7rZZ5MSXn1k442XBuY6On01KjREOYhSP34dLKQ_0
Message-ID: <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_045026_867077_FA47FF44 
X-CRM114-Status: GOOD (  14.12  )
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

Hi Conor, Krzysztof and Rob,

On Wed, Dec 9, 2026 at 7:28=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> > Their current lineup pairs less performant SoCs with the "cheap"
> > (non-STM) trackpad and more performant SoCs with the haptic (STM)
> > trackpad for business reasons, but this is just a heuristic and not
> > reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> > with Rob [2].
>
> Yeah, I figured it was going to be something like that.
>
> This patch seems fine, but I would like the country code default moved
> in here I think.

In v5 and all previous versions, it used to be in here. It was then
moved because a "HID country code" could apply to any device, not just
this.

As I noted in my reply on Patch 1 [1], Rob and Krzysztof previously
indicated to me that the country code may be better suited to a
generic schema.  Could you please discuss amongst yourselves and let
me know which is preferred for v7?

[1] https://lore.kernel.org/asahi/20261207-b4-apple-mtp-keyboard-v6-0-5981a=
5a9700d@gmail.com/T/#mb42ee4fc79beaa9aa176248407d4418929212402

Thanks,
Michael

