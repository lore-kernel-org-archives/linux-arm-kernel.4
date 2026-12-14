Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49782606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pSC2QjEV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmEEv+JR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wFDhzI8Cr0KbuIJoFnGZDK+NEi3IH88Xfb1vi/ATjZk=; b=pSC2QjEVRGRSNL
	K/2Qca5LuICGmmFuSQRZbOGAmrNiwD5zZzr3IffWHtVwtVEAe81h9B4U7ZM1CXwXlxTMQdWRaS7qT
	cPOqokLQDcSn/Gypagw2EA1TliNpRXox+U85Pl2rXiYj4RKpESGoo7nQl+jYDWgTPHFQduKKmw2ZY
	R0oJT4inUnRIDx4eKHGXtF2dD7X9T8lBaxENza+U2Z2J8EdeFn7k5sAz9PpTSV1vlwpmDpD/A6jlL
	XJQBs3eUSisq1Oq7fqAMQF+5YoXZKwFlbd1UtnR0ffGRrqVo44Hm/VfoLHbWOheYIvPH9uOwismpW
	Vr3TWZRhyCYeou3tamxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5YW-00000007XHv-2bZD;
	Mon, 14 Dec 2026 12:53:28 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5YQ-00000007XFV-3Ykq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:53:24 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so5522513a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252800; x=1797857600; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFDhzI8Cr0KbuIJoFnGZDK+NEi3IH88Xfb1vi/ATjZk=;
        b=fmEEv+JRIfvRZrCWLWfptGab8WeTPTGhnyJ9x5GiJ+QfMkR0fhCQ74gAL2a/hReA0h
         0IesB5hBu7UM7sp6gxZC2ylYWJqTrn9FDI16TtcJILIshwAqDh5Cx6ESKzVxpMlNHllr
         c5sNIfd68D2hP9ZqmiM7RFAt+ThvYqPQ0oVaep3tU5BiqljifdBMzm782NsKwjRiEevD
         v8o2CyaMOPwWxZ9wyqRnG0BZidmuZZ4eC45f7b8tIi8yIuzY0MVDwGqVUmWnaysr9gDL
         UiikXHMArG+ntdOW1qq/r4MLoAqXBmB8zoWv8wFkD2QZfSCtf8HKis2goBfa8LMNyx8H
         /1FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252800; x=1797857600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wFDhzI8Cr0KbuIJoFnGZDK+NEi3IH88Xfb1vi/ATjZk=;
        b=kW9E2M7ZFmaEqnTapT8aYHmcTO9c4Jnk1aLFa/DRUSjRiygqvag93p+yCo2SfA1IhM
         pxgwtJh53rKBf+AA0L29O71Pmz2+KVA+epYHo585ZZZwCIz7Rq69HpnGTGXGkoJ/OQs7
         /0KEBS/s9WAvMAKXezQ78R1W1uVhpWIk4HzDTd7UFj4BYGpkBRf1M+xvTctVS3eCuv1K
         G2Cn8jd216HGPuPHG2M0rqZXcgwU/m6U15XE9AxzEIaCbjzKNmi8djFcDz4f5TFhNfuw
         LJEkErlWEe6/sWtgo5aBncCRW0zpXQP+EissdGxQpk5yat/PkSAI+6C9hWfFhqM68dZU
         iyZw==
X-Forwarded-Encrypted: i=1; AL+hErEBFogFtgs9FZ1cSfAY1U0ZAhZB8HVVanUqySr6my8qrCFwcTZtSPZYzPCJ7u8u/ZvwRHcgzTh2+Ei9oH6nc5V3@lists.infradead.org
X-Gm-Message-State: AB4q+uGDeSs9qHLTyRpVOhrWP98lHKfnUqCFwl0NZr6KHSq7jOVdLlXg
	vnWYNG0Vi6q5z/fX1Kd0UXDSDBkKAKl1WQsPytQl8gyqYLcrj0YWCZYUv/Am5SZM
X-Gm-Gg: AZFdTZeC6DX9clQNRMDhDUyasIsQbfgUpqDPQzK1nULczPlWDDYC3TwKwB6YrEQyi8c
	WhOIA5PcWRcZ4/SDuewXcZ+rc/0SiOo/4K+l5NobsmksZat5K3IzjfZI9gIVbC1M5CZRYPN+uWp
	XrcZSrHYK4jPPeRiEwsuCNljw3zeOPBq5G9GGX+5qEOHO3zRvLhoEotPFh2ZoSzIo1+JYkojlem
	O0GOBW5WNOxvdRLNd+nDv2ykU5QKKuGl2gGvGOlpFLFUdn3y1vq6lQp7p5R7o+uLM7Dn+/NU90Z
	XQy9L5CwE/6orzTdWCGlDhhs8cC46nTef+ruvHfeZCyhe+NvIGnqRr2FdV9Jh9C3q4NNfNZgdW6
	SMDvOIFRFS94J/f+S9PYHyXii4hNNT71F1g5Nn5zQZa8yV5MYMst0mG/pf+x1WqcRWgux3O4Uvo
	PhsEQcUPEznh5XDzv7W3BQ/2ZLE1EMZn99k9ou/NCESOq1Ri/ZzyR0UWM43RSvLOpi4E8eqidCS
	xMn76CW2m4h4Fi5efQfNuvIXgAmzzuTdCXGK+HSb7MgOoOjwlUbWt0ZrVyTlqs3jMy+SrcbiQdY
	z/iWMi54VSzj9mxCMwFiDG/r9gM=
X-Received: by 2002:a05:6402:c709:10b0:6b5:8c80:d12d with SMTP id 4fb4d7f45d1cf-6c36ce342ffmr2318335a12.37.1797252800295;
        Mon, 14 Dec 2026 04:53:20 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef83sm1984849a12.20.2026.12.14.04.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:53:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-bot@kernel.org
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Mon, 14 Dec 2026 13:53:16 +0100
Message-ID: <20261214125318.3215242-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-265576@kernel.org>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-3-wafgo01@gmail.com> <sashiko-outbox-265576@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_045322_898688_260DD866 
X-CRM114-Status: UNSURE (   8.51  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 01:12:41PM +0000, sashiko-bot@kernel.org wrote:
> Does watchdog@480 actually provide reboot support as stated in the commit
> message?

Yes, with Linus' restart patch for bcm7038_wdt, which is in the
watchdog tree. It's linked in the cover letter.

Wadim

