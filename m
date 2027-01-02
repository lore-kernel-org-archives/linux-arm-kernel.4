Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F0B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 12:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MaolSRtV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giZQ9KkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=; b=MaolSRtVJ8WYyTzNh2nPjJtYji
	O9OOYeTZqFnwcYio+8J8C1PxC/V0kCag5/6F6KEQ3XND7hcAp/M+dvLXj9ZwnlOnQnl2PxbjsLrQG
	aTKgtNbHddA2pcXned/ZzNb9u43/HTt/iuXrHVAyNlJ+B4dittH+tM5rIP05OSBvSTTpapWC/W2ja
	+zdfHYenx14d6jEmcKAb73DWJ0f+YaWU6KK6VRRi98zMq76xx94NnIcpwwNyiJ4qFt97U4kLZ8E6W
	CqhFNB7k0z9Qzp+92vuYGQpsEbhrr7O/e/6lS3yzlXFPFJP7mgEd/YR4JMlCXobkyIHho4v91qeNg
	yu7NEcvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyN0-00000002VaP-3xlT;
	Sat, 02 Jan 2027 12:38:02 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyMy-00000002Va0-17FK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 12:38:01 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so5122376f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 04:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893478; x=1799498278; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=giZQ9KkWVdsR+X8ck7/2SGhyu97ldeOsUb4A4vhgQzf9FS+bEUOILHSJ8wzUe7Fyj6
         zYJAyhp/fJYkv2i7mBNHnMVjLbpysn0vLehJYXHA6s+iJLALoXu9y94kgdJB/b5LDnd6
         qnqeM8p0EzcCpEwgrLKCeQcDRWTq6zNEr1SZSdoZX7VbbPiZcTikwJgABpG+zn0vCh1x
         lHnGYNz8+NJ1ov9jY/vFjbhCm2P5qBOUe6B/ESCaVyow5e4ZjKdwp0Di6gLt34JEXQjS
         zlt6aqgFS2D9BSTdMcy23D0TBDG6MFbaBeokJ6VHgm4fu7EQokAG6cVDtz44f4z1KhMu
         URZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893478; x=1799498278;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=G9JhTxXHBSMWtyoFSIimWgUxo62Godat9rxnMpfKvZND/r9TFSe+XmhhTrR6EVZ69B
         UrMBqO1Rh5ZOETTwMge+B1rmtDeVQp8RSEevSnUKvuqEVw8MpQnGlUYdvc+75L/eHLlK
         YGmB0DRpdIwgRgoKapSBVlAbhxA6gPIBY46vqmfY8Gq0pH1BybbL+kLmOVw7arPWme4K
         eGnHeXQdxoEYhgWKCAC4seZtbm3thSGm5yzh2IHkfh8QzvDjFKKqR9R4hYTQpQBelsZ+
         Q/urIcwNlcbOuOTpZABcGhyOsxIRA8q53uk8R0gfEw/qF41+bKgY87ueYnDoK1pavpx9
         vlgQ==
X-Forwarded-Encrypted: i=1; AL+hErHI5qsdMz0Xwcovzg+NoaV7McJrknzKkZPV94botTTIKLnAx8fSyWulFNwWISh9rR8cd4kfcFFN20SxBoBOKiIH@lists.infradead.org
X-Gm-Message-State: AB4q+uEED9kN9bzV8inW7+pkNZ0Qeipwl7aYXf9S47oGoK8pAuVxcS2p
	sSTIPUYosg4UByaYWGI3sq+p72+Wxox8FIlTyUOug5ez0hJNl2FzU37m
X-Gm-Gg: AZFdTZdhnxUS0MdnnhRKn8H4YE2MF2X6QGTyOD9eHMEMNrHzouN2wJjDcw5MonvOFyO
	Bmck2qm6Ziz8lWfEJ9s1WbHYKMlNMi+0K/mh97r63UCFgs5jssMxL00R7BVJvouxsqHpaPloHke
	Im5z4OV3viWo2aN0xzMbEmyITieP5Uqs+PhyOt0OsfCirQYl292qrXqK+4vQQKiTdumGFdNq/6B
	FftuvRzY6o0wY/fke4Qj6PkudMmebE0tn/e1e5Y8RfkGm3w9zFjM/lzBpFiFRboMY0sWjBX9L6+
	pPMxc/hNNlOPoVVUqp7lDNfV2xH9ENVL+skgWgRq/De43B/YiBsJI991Yw+KcMroMWL+wbseC2c
	qcRGs6FS6s0A7vk3sYRSXMrRsy5WRVjpi94a6VMjcspCFRX5sFpPqqcK4MCcEaJspaWXVSeiY88
	FEpwRZiCm1PKmJKj9fjxSQ7/Qgu0V0G263gnQD7tzw/bo+aVw5RWWL+BV0c/agWiDItqpVh/lnl
	1msM7KYguACCc/mMwA73cZ5XkuA01P7Bj2MCBlaRtxiZExaRyPiYoYzLYSJAnlA0NpZD9AO/ux5
	BSYrhZ31IcpRVZSf2NKGuo90VgBDf1Y8AIS79Y0XstNV5cEjC7bv+FYflN8nv5ZmMO0YM1wtJrj
	JCuu7jyabmVZPe9eVd92hM+MlR6ufPOcCseFW/WnPAZcj7Vk1j5OM0Mh9FDJyFrL1eA==
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr380114345e9.26.1798893477747;
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
Received: from [127.0.1.1] ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm174181825e9.3.2027.01.02.04.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: sashiko-reviews@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Kees Cook <kees@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Daniel Micay <danielmicay@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Sat, 02 Jan 2027 12:37:57 -0000
Message-ID: <179889347702.3847910.17073204027531256879@gmail.com>
In-Reply-To: <sashiko-outbox-295342@kernel.org>
References: <20270101110511.2901389-1-ahmedsabri85@gmail.com> <sashiko-outbox-295342@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_043800_354057_C03898F3 
X-CRM114-Status: UNSURE (   9.56  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks. Both points are correct.

v2 will read the sysctl with READ_ONCE().

The double read is the case described under "Not addressed" in the patch.
Only root can write this sysctl. If it is raised during an exec, the stack
of that one program can start below the gap reserved for it, so it may have
less room to grow. It does not overlap another mapping.

Catalin, Will: is READ_ONCE() plus a comment enough for v2, or do you
prefer that arm64 saves the value once per exec in mm_context_t? That is a
small change inside arch/arm64.

An AI assistant (Claude) helped to write this reply.

