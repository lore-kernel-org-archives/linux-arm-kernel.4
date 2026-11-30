Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E61606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tELL3lX7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENbovE+f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=; b=tELL3lX7TbqXWX
	+fAYXuyHOM1D/tmPZhcsLNOMoDn75FKPC58BiP7R7KnNdXrTWsyVa8/kY6dR6b6ik5MXMZ7LjT0BN
	U8JFjxF6S4QlD7/Gy4nn0QSkc2INCcsm3gHSon1CdeuCSSsaqpChe5JrysbzR4EuNbKG9LW4pCRI6
	DzWgWZgt9S6i+Gu/LgNBifznvj1MKoZyV9DCBOzuiKafEY/Ec2PmoJpKZgVAWxUBLeA2zw+HdY9zj
	OuVSBTK3YC/2Sy/jyWjicpEI9+9TEbxSmuoYyXS3izlqlRNmrmDs8E40J9G4efZXMBDaDgeiuXHIf
	FHK6CsH8wmS2KBKhS+Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzzc-00000004QUp-3ib2;
	Mon, 30 Nov 2026 11:56:24 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzzQ-00000004QQ2-1z5e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 11:56:23 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b6b22be970so3826155b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 03:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039771; x=1796644571; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
        b=ENbovE+fYjyRPcZk0dUTNrJI9VycgHqWNWh+kk09tezaeiV5xF/oCMQ379w+KKPTDF
         cdT1DDXij1Rgau6HCkOC/UrKensoEtGtT+M+03worjXUO0FfZnWyjBSxQvj3Qx1hXG1i
         SJfYMOmbnK/AAxlXZE0L12IDCHiYqwpB9MGX60wPDXncNjeF2E2gcNU3MCiTWmGSFk2c
         f8ywPfCmk9qSOMYC4Mr9HLmT3V4QdPmU+8XYQqssfivUX+yxVfFfd2py/8lDqw9hPNKG
         qhlCh12ChYeShY7AfvsPWpkXaENWJjEt0FNOsgG56feIR1p7Zg5+RNCBk9tlDWZ8NecZ
         OVHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039771; x=1796644571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
        b=gRWTD86O38u2c59CGelFor6kOGs0KoU8n0i7p26njkwLTiDgwLEDKA7392eQBqfHC9
         M22AtNOiUweyyiMSqxKYsiP1fAQS8cPc15ReJKsKn2k+ehkNSpfixw+RLzwOXFEFnQyQ
         +cK4MJnA4VhTQrmbQC3NK0cVsoacAZVbJKEJqD5rwY432kEVFSR+4F7+YF2CWdjMfw40
         7epTFJfPzTzOhc3hi2Oy1zQjhRmVoGGrQF+OBOwdAehw7b59wKVcOV2MrbxVN6LQGiAF
         yYIoo6JAt/t789KL4SDGmlOXtb242E5cfu3UIHxfpSA6a5OEZfe8cGJtfIwYCS1prHQ/
         ZYzw==
X-Forwarded-Encrypted: i=1; AL+hErHY4Dv7k1eInkOVb9O2fhE2/nKOMUkrpzpZiB2xccLk1OXU6UnU925nOfO/46yeSTQecO73S4ma7qjUjv/4hvkW@lists.infradead.org
X-Gm-Message-State: APuU4Z912OSDRlBrNFWOj/7zx/ajm89eexVfgWKE0zQ7i8WXLTgbxlHU
	MLLs2s8PoeHmZPvXffYLiqGfMJ4Rzp7+mzYUMPxr6dLvOP2IH4GgdeTuqhiAsfzi
X-Gm-Gg: AZFdTZe1ZWZeek1tZuQgwX/FLVvEK8YmIuu9do8rwGKDKYFeTMbsOrmzaQwNGC6qohZ
	6inzSsGuisQGtMpo0de8vN5jTsMPsMfvf71cfYvRVpfztzRaO8R5Ms2RyJcBxgO4RmHMBVER1me
	sDvE2Ankx1zeVkpnDqP78fEiiLYL9qciaLfvoI/Y3p+JV8l9Ul4JtnT9cwNGrupeXXMuOFB0t+p
	kJv23VET4qCchCw50CUzxahqAFVNuOQb3t23f0sS/PsNul5/Yxzh6MyjrLWoVyzkGjxWcujdA7U
	TNNOM5v29MFevR0ga5pQB3UcYEQmVUVpen/Ivl9GqpFcYu2Jf1Gw4LLwbS+4GjxF6/D3TlUXA8G
	YxiYma8AgbSw8Ncs4kXtc5UvQ2v9zdo9RAr1NUq7S8IKjk+cYiTo85IzvElNCoOUF/PMFpRMM+N
	8uWAT/+PO6i0qC+mYYHg1OBR7lAebMZvz7o7wNiuEwhb0OfFPEr24YDmFgu8Ip+mv1Q8ofqmXCh
	RIz0+rNdJNwBu8A2z2wh2Onesok38JzRdoIhowOkHAnC9l8SLNx1fv/jyY4qzVoU81hoj2nptKl
	4m6uXzdlSb6shboScYBJci0XenNf6o7gyw==
X-Received: by 2002:a05:6a00:aa07:b0:874:32d1:d3d8 with SMTP id d2e1a72fcca58-8c87c196752mr34003962b3a.21.1796039771382;
        Mon, 30 Nov 2026 03:56:11 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm17356742b3a.48.2026.11.30.03.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:56:10 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.clark@linaro.org
Cc: leeonion.muyu@gmail.com,
	leo.yan@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	robh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
Date: Mon, 30 Nov 2026 19:56:04 +0800
Message-Id: <20261130115604.1129953-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <"da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org">
References: <"da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org">
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_035612_518953_5A9E257F 
X-CRM114-Status: UNSURE (   6.23  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: leeonion.muyu@gmail.com

Hi James,

Agreed, you and Leo are right. I'll drop 1/2 in v3.

Thanks,
Ping

