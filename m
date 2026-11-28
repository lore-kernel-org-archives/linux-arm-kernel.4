Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71534606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 20:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gcF9GUPk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIGBrvzC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=; b=gcF9GUPkh6UvyG
	ALcOaOdA5J6DdhALcd9KTSdMkMR3POrblEEASBScymgPnQjTM8C2kXlV2ah6XZm/mwEICjoEH2UlF
	X/SrAqDpD+BzK0B32wkwJdKLqMH/1VmOJCJ5yyIggu9BQ+gFjsa5ZRvDUzBxAgid49ON3i9DkUtYe
	n0YxyGfb4J/EKJE1s7uGyqV2lt8IRM8dw3MF70UIaYjY1beXlJey4m0PIMlhKvb5U8UMYbz1LxpxH
	QdVELuqklREAotDIXyvhgsJwEiLDm8iPCN3QhUtB2uiUHzm0EDjubQxw5kGw65ZIh7VxAwgmbwA7a
	B+w0cQ6OLVIE3ZyxkFzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOsn-00000001AMh-2L5I;
	Sat, 28 Nov 2026 20:18:53 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOsi-00000001ALw-0IDW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 20:18:49 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-86288992de5so6653278a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 12:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897127; x=1796501927; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=PIGBrvzCBIIuR69K+ru47foWAQOkAmBZK51ewDVNRzQbX9qKXmpt6T5Bs1KEX0SqdZ
         PbVS9wDuU0xdH7n4QOoOeJyAZ9ahFwdS0b13DmM6MVSmkVYIR8KTevS5eL4nLdahWR++
         +pwUvawxItum4HCtp5iZr18F6E4e1dNqRgpdMyg13hVZRrNO5G7bQxQ2xrnkZZRrrc87
         ik2QrwwX72FshoDoysrJFZu6OifiUOzIiP+KwbQ8DRk3sOya6Fq4jjI4edlkbg12869p
         vxDjiyz2snTAeZqyG0nCQlanz8RphqBANxfhlXxX1jPJIsOjz2gq/FoCupsjeTXzum2k
         7SEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897127; x=1796501927;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=Zzm7cg3yIC5g8qp5BiHDSH5Z4V6XWZEdxXp183NUbOX/B6m2ZGtN38epk7+lQBO6hm
         hFtvDRqjrg1KRmXcl8LB4wwoQrM/luKPIjueL8vsBlYb9Yx0xRHcsmsH0SzijpY518oh
         FomHyquLZ5D1/57TeHc6yLyWnjWfwpOJ55MPWBrFU8cSFmXHkyHHzZYDzuAT+h6jvYrR
         KbCUEPkG1Tz40E4LYsmA0CC54Z+Uly/XpgvfjlD/CGIjSJBxmZ3+TJvv07ZNMaW6gDMU
         llRGo0Z04Qff2L2jYg0xtbvTnTcCa3jgRE1vFfxd4hO7USU6OnNnU7xzQRQHiH1wFAKS
         bdXg==
X-Forwarded-Encrypted: i=1; AL+hErEmIU15XAJoTbvnvCmxzWIQ6l33bI//3erNDKch47JPe0VcLhBbPxdnTiWG2WJeWYt679bo6X2U3BHd9JTXUzb+@lists.infradead.org
X-Gm-Message-State: APuU4Z/GqW1gzCFhsVUhLOFxc7oJxrSJi5YG2kSOT1VKv7GPFrgh9SPm
	dDGKsQCmrivihPyKGIsiP50K+jyRwfP8VO53n6/NEAbdWE78RyHME2Opc8+RJMuZ
X-Gm-Gg: AZFdTZfDjj8n5yzHm2qC+ZnJmP+gviYS9kUl9JFXdeUBVG5NN7CRV8Znzu5IZGdeWwt
	Pzt9gDaj2+pfqVff0lCopxm94UpoR5hv2s8dlWhN+ZpwOLAdiqhqSl0xYB6Cbi1p7lC94h7M3T0
	Ut1pkz1qGNNtEFCVguqmyCt5dFTee7lJDZcTpMc7K85c9TV2W0VfNAe3RKRlKrg1fAKUC7M5jua
	wBEhoV2f2+hTGc6kUa2vN8SB79dVXFdNWGeSQNmQCQkjETDYMNQW0kZuHghmbIO8DaVDO/YMg3s
	pcAR79vCqhL9u22/V3kNI48BwTruB+zwk9bLMkq+Kz9cN+JnTXsPadQ3YNv78DESbbedfjL+8Mb
	0hf6bSHj6MjC51HXeIsnkYKDteWrCVonPjiKRVLSvrmfXvoYXlz+Gv3OtZ/Ar7N3+oaweuUq8lg
	k9wPnG8eVr02rfEvZYpf186CBKLoN7e0uaPDPMUTiGz47o1DpuJg3j2iAwi8dC8fHas+x+rZK9u
	IX5YxLMWyKMeh22hpOnVXQuVoG32IwqoLXk+2JsfC4MF8gi26QjN0jFeXYLwLosXdKAwUmcBGbO
	nMj+5LEVMY7AY1U6FLDKnRDNikxHb20eu2Nfj0aWlBSb0WI3BD8nHB2icKdoS83JliR5/bme5sQ
	t+p8GYLuGHVeTdP8OH6fkf0IPn/o=
X-Received: by 2002:a05:6830:2587:b0:863:3a1a:91db with SMTP id 46e09a7af769-8633a1a9fffmr15373346a34.11.1795897127059;
        Sat, 28 Nov 2026 12:18:47 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631670c44dsm19465810a34.0.2026.11.28.12.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:46 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Norman Herms <dockseed@proton.me>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Sat, 28 Nov 2026 15:18:44 -0500
Message-ID: <20261128-a733-dt-v6-07-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <0a7f4a31-81ac-44ee-8cd2-7b5526af7442@arm.com> <IUp5Ow8SUNdgtour7we7BN_rry0fuoBNw-ucfXERukfbwTWvoWo5QjYLXAzxftTjGnsuhCCnwvxZ5fBpL6pFPL62oTr2hZddgE6XmrQ76o0=@proton.me> <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_121848_116995_506463AB 
X-CRM114-Status: UNSURE (   9.69  )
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

> Regardless I wouldn't want to leave it completely unbound, but
> instead provide some limits. I guess for VDD2L, potentially the same
> as VDD2H, it should be 0.87V - 1.12V, which seem to be limits Google
> turns up for those LPDDR5 specified values.

v7 gives the A7S ELDO1 (VDD2L) a range of 0.87 V - 1.12 V.

Per Norman [1], Radxa's boot0 sets DCDC7 (VDD2H) to 1.12 V, above the
1.10 V maximum v6 has for vcc-dram. v7 raises that maximum to 1.12 V.
With either loader neither rail is then moved after training: on our
chain DCDC7 is 1.08 V and ELDO1 reads 1.075 V, with Radxa's boot0
DCDC7 is 1.12 V and ELDO1 reads 1.10 V.

v7 also drops no-1-8-v from the A7S &mmc0, as you suggested on 5/5 [2].

> I will adjust the DT for the A7A.

The A7A board file travels in this series as 5/5. Should I make the
change there for v7, or would you rather send the updated file?

[1]
https://lore.kernel.org/r/AzjLG4iAqXVYU5xs3jzLGCHNElMjyalfu_xCbgGLeyvgkAXIXMDFHCm4LUyEe1sq6C4gcLhjyje0myr_eNKHhYEmWpoAVHJF0YHgGW7cDVA=@proton.me
[2]
https://lore.kernel.org/r/5cde8317-61c0-4405-915f-44fcc3c54389@arm.com

Enzo

